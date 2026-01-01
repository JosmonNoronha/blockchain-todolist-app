const hre = require("hardhat");

async function main() {
  console.log("Deploying TodoList contract...");

  const TodoList = await hre.ethers.getContractFactory("TodoList");
  const todoList = await TodoList.deploy();

  await todoList.waitForDeployment();

  const address = await todoList.getAddress();
  console.log("TodoList deployed to:", address);
  console.log("Save this address - you'll need it for the frontend!");
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
