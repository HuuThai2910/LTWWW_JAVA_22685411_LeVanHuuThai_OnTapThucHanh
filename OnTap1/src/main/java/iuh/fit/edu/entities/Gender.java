package iuh.fit.edu.entities;

public enum Gender {
    MALE{
        @Override
        public String toString() {
            return "Nam";
        }
    }, FEMALE{
        @Override
        public String toString() {
            return "Nữ";
        }
    }
}
