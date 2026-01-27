#include <iostream>
#include <string>

// Classe Base
class Animal {
protected:
    std::string nome;
    int idade;

public:
    // Construtor
    Animal(std::string n, int i) : nome(n), idade(i) {}

    // Método virtual para fazer som
    virtual void fazerSom() const {
        std::cout << nome << " faz um som genérico." << std::endl;
    }

    // Método para exibir informações
    void mostrarInfo() const {
        std::cout << "Nome: " << nome << ", Idade: " << idade << " anos" << std::endl;
    }
};

// Classe Derivada
class Cachorro : public Animal {
private:
    std::string raca;

public:
    // Construtor
    Cachorro(std::string n, int i, std::string r) 
        : Animal(n, i), raca(r) {}

    // Sobrescrevendo o método fazerSom
    void fazerSom() const override {
        std::cout << nome << " (Cachorro da raça " << raca << ") late: Au au!" << std::endl;
    }

    // Método específico de Cachorro
    void abanarRabo() const {
        std::cout << nome << " está abanando o rabo felizmente!" << std::endl;
    }
};

// Classe Derivada adicional
class Gato : public Animal {
private:
    bool eDomestico;

public:
    // Construtor
    Gato(std::string n, int i, bool dom = true) 
        : Animal(n, i), eDomestico(dom) {}

    // Sobrescrevendo o método fazerSom
    void fazerSom() const override {
        if (eDomestico) {
            std::cout << nome << " (Gato doméstico) mia: Miau!" << std::endl;
        } else {
            std::cout << nome << " (Gato selvagem) rosnou: Grrr!" << std::endl;
        }
    }

    // Método específico de Gato
    void arranhar() const {
        std::cout << nome << " está arranhando o móvel..." << std::endl;
    }
};

int main() {
    std::cout << "=== Demonstração de Herança em C++ ===" << std::endl << std::endl;

    // Criando objetos das classes
    Cachorro cachorro("Rex", 3, "Labrador");
    Gato gato("Mimi", 2, true);

    // Usando métodos da classe base
    std::cout << "Informações dos animais:" << std::endl;
    cachorro.mostrarInfo();
    gato.mostrarInfo();

    std::cout << std::endl << "Fazendo os animais produzirem sons:" << std::endl;
    cachorro.fazerSom();
    gato.fazerSom();

    std::cout << std::endl << "Ações específicas de cada animal:" << std::endl;
    cachorro.abanarRabo();
    gato.arranhar();

    return 0;
}