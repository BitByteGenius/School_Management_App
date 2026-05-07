const {setGlobalOptions} = require("firebase-functions");
const {onDocumentUpdated} = require("firebase-functions/v2/firestore");
const admin = require("firebase-admin");

admin.initializeApp();

setGlobalOptions({maxInstances: 10});

// / 🔥 COMBINED FUNCTION (TEACHER + STUDENT)
exports.createUserRoleDocument = onDocumentUpdated(
    "users/{userId}",
    async (event) => {
      const before = event.data.before.data();
      const after = event.data.after.data();

      const userId = event.params.userId;

      // / Only run when approved
      if (!before.isApproved && after.isApproved) {
        const role = after.role;

        // / =====================
        // / 👨‍🏫 TEACHER
        // / =====================
        if (role === "teacher") {
          const ref = admin.firestore().collection("teachers").doc(userId);
          const doc = await ref.get();

          if (!doc.exists) {
            await ref.set({
              fullName: after.name || "",
              email: after.email || "",
              phone: after.phone || "",
              subjectId: null,
              assignedClasses: [],
              profileImage: null,
              isActive: true,
              createdAt: admin.firestore.FieldValue.serverTimestamp(),
            });

            console.log("Teacher created:", userId);
          }
        }

        // / =====================
        // / 🎓 STUDENT
        // / =====================
        if (role === "student") {
          const ref = admin.firestore().collection("students").doc(userId);
          const doc = await ref.get();

          if (!doc.exists) {
            await ref.set({
              fullName: after.name || "",
              email: after.email || "",
              phone: after.phone || "",
              classId: null,
              rollNumber: null,
              address: null,
              gender: null,
              class: null,
              dateOfBirth: null,
              gurdianName: null,
              gurdianPhone: null,
              profileImage: null,
              isActive: true,
              createdAt: admin.firestore.FieldValue.serverTimestamp(),
            });

            console.log("Student created:", userId);
          }
        }
      }
    },
);
