Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311552;
	b=z/3oa7ineOy7kNPIJ3AstJiKlC4Hy9PyCj46j6Cdi0XOf/4x/TJoSZObb93ELWGO/rqm
	 BCKaiQe82+olj3zSU8hb9dtmQ6f33cUCLhys4gYhD8zsMYTYn4PdnKfPFQt1KMYxGtAZE
	 rBO9M8mWz0d/BAD4WnNUcJnixEgtSNDsB4JwMFhHdZ+x9NjOL0CwmpHNkYW8EJcqNad81
	 f1/tN6jipnWYe7xaml7gUQMzHiyfDzsiA9/SgNbvYvz0MAVt8A7XQLtI3j9AMeBxD1XLN
	 rKN6XJoqlf7dPsHZQBd50XOwpt58tWjkhrMUUXT+8MG4eCBtDt/FznFW2YaCmrh0vmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311552;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Type:Content-Transfer-Encoding;
	bh=zB1zvGlIkdV4TBDBxHWVkN/a46xn10GyNDCpp3aGgS8=;
	b=FtcIEk2IQHbDtOz86CqM6nNUbdkR1cD+lh2xTznJPFR1C0QpJ7kForwElpoutBiNQ2iJ
	 ULeytobtgDk19F5XxO66Vb0yws79oJIzdFbs3QNIztGfUZsdEYcUDCwSmstUBwYacGcJp
	 gxoR7ZpIHSixCM4v6Nxz5lzGodskx0acukNO6iMl425bZyeQAqkVd8frzRaH9AbpYsvV/
	 MUE7zi0wE0jSuUebIC2MdL0RAbY/5jhttVa1GIBHuVFCQwLTELSM399CtTLtsVU9pcJcZ
	 Omi7VW4WuIM5SDBr5kmLYkYZkHRMqmnmJNmfQTAXk/3+0m0r3M9k08KYfYVJlR3EArw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arJwgNHA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E39606A681;
	Thu,  3 Dec 2026 15:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arJwgNHA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 849571F00893;
	Thu,  3 Dec 2026 15:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311551;
	bh=zB1zvGlIkdV4TBDBxHWVkN/a46xn10GyNDCpp3aGgS8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=arJwgNHAy961dI8W5DBQEV91TuylVFEFa3iNcaD/yjtf8xpEnfq31TitEI2rpD8Jy
	 xrsoHo+pJn0Tm21diay4G4RYVRyW1x9URH/BSg4Fi9iEXEurwg9rfP+jPSIJL91EJm
	 jHTkxk8TBSWemMFZAEV5eL8xy85U4nZA1cSyiocIRF0bkaVhFQfZQHmjNDPAotxRxq
	 tXfSPJ2GQkXNqTqFDTbPBUGZFKQPflTNcZL9O7t8v9LX8NosZEaoMj0zbXl0G+7HXa
	 AeNJYmrHMfWcOZheDDAgHRB5tfgmluuDNbfzaRd02vBLitPdDsGP4v1BaZ1JmdgkxR
	 cSMh3CmDs4wyw==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: soc@lists.linux.dev
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 2/3] arm64: dts: samsung: for v7.5
Date: Thu,  3 Dec 2026 16:25:36 +0100
Message-ID: <20261203152537.145637-5-krzk@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203152537.145637-4-krzk@kernel.org>
References: <20261203152537.145637-4-krzk@kernel.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3130; i=krzk@kernel.org; h=from:subject; bh=Fzby9rEeTbjwC28jYcc2fXOC5FkHmNYyVxdai7RccwM=; b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrEYnye3zOAotpI0kA2ppsekC4AdWX7qgn/dWkO NH/fwnDH0SJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxGJ8gAKCRDBN2bmhouD 14uWD/9ywfmxnl0S/S9U6KI45U5Vs5bDqHNpoEi1P4Xbt+7tPxc4vHJx2v28hXry/JSPebYO3hG T86oYDXqAzQgKF8g2fz3VL6r6FtdSfoWd3XGsLlb/kgMSlcV/StInQDDiQ1UVTZQUO7qz+rtMEC xQfZlHyAuJBSCM1xe5n1CHxeoPjdPrDgdpKOC5Az4fkAdEyW1PKO8A/IIxBa4ntvEtmmld1gNfh 8jzgdskkoji8juyODJi+C0ncrdseR3qwy+M52il1he58j0cdzHx9XlmI9GYYBBxAmnK7selXC3P jSilA2ijI3QdTaAop+qNdMr6TL2IMFf0yqBNHyKlRqS45PSMQNBE48KXin9gO8nzHAvdl1f+DsR xRYPhvNUb1q7KwF5JJAhVkzmOfla99/xlZOkbNkYNk4pGc7ihNy7pq2hUOqIUG4bWWL5p2WZ1Xn p0fDMF9nsu/hp9lzpOKba9Imx0jFTSTkUzCxEi15k9mgzUhZA9/PMODlZNkMtZx2goRnfbgjU2B BYpnM8pw7ZkHW3lgPE4Q9FKo6v1BxlSE5BecV6V73EK1lvP/QyDxKOF1tPwr+GeSUO81A+gTmpY oCBEfOiUyWZqaSwXFicKd6wPrWQg+hCvGUO+ZVDh5zeTKZHaTQNN6Tca2OQZbDzZvAiieZ3Xos+ qccCGEapvMfDXdw==
X-Developer-Key: i=krzk@kernel.org; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/krzk/linux.git tags/samsung-dt64-7.5

for you to fetch changes up to 9fc107eb98607171cc06f6a0cc429c73ed285e33:

  arm64: dts: exynos: gs101-pixel-common: add BC1.2 completion time (2026-11-29 11:29:47 +0100)

----------------------------------------------------------------
Samsung DTS ARM64 changes for v7.5

1. New boards: Samsung Galaxy Tab A 10.1 (Exynos7885), Samsung Galaxy
   A20e SM-A202F (Exynos7885), Samsung Galaxy Note8 SM-N950N
   (Exynos8895).

2. Google GS101: Add thermal management.

3. Exynos850: Add ADC.

4. A few improvements here and there.

----------------------------------------------------------------
Alexey Klimov (2):
      arm64: dts: exynos850: add ADC node
      arm64: dts: exynos850-e850-96: add soc thermistor node

Amit Sunil Dhamne (1):
      arm64: dts: exynos: gs101-pixel-common: add USB-C PD timer and revision properties

André Draszik (2):
      arm64: dts: exynos: gs101-oriole:: Revert "arm64: dts: exynos: gs101-oriole: add pd-disable and typec-power-opmode"
      arm64: dts: exynos: gs101-pixel-common: add BC1.2 completion time

Geert Uytterhoeven (1):
      arm64: dts: exynos: gs101: Drop CPU masks from GICv3 PPI interrupts

Henri Ommer (2):
      dt-bindings: arm: samsung: samsung-boards: Add Samsung a20e
      arm64: exynos: Add support for Samsung Galaxy A20e

Sam Protsenko (1):
      arm64: dts: exynos: Drop deprecated regmap from reboot node

Trần Trung Nhân (2):
      dt-bindings: arm: samsung: Document greatlte board binding
      arm64: dts: exynos: Add initial support for Samsung Galaxy Note8

Tudor Ambarus (1):
      arm64: dts: exynos: gs101: Add thermal management unit

Umer Uddin (2):
      dt-bindings: arm: samsung: samsung-boards: Add bindings for SM-T515 board
      arm64: exynos: Add initial support for Samsung Galaxy Tab A 10.1 (2019, 4G)

 .../bindings/arm/samsung/samsung-boards.yaml       |   3 +
 arch/arm64/boot/dts/exynos/Makefile                |   3 +
 arch/arm64/boot/dts/exynos/exynos7885-a20e.dts     | 123 +++++++++++++++++++
 .../arm64/boot/dts/exynos/exynos7885-gta3xllte.dts | 129 +++++++++++++++++++
 arch/arm64/boot/dts/exynos/exynos850-e850-96.dts   |  22 ++++
 arch/arm64/boot/dts/exynos/exynos850.dtsi          |  12 +-
 arch/arm64/boot/dts/exynos/exynos8895-greatlte.dts | 124 +++++++++++++++++++
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi |  12 +-
 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi   | 136 +++++++++++++++++++++
 arch/arm64/boot/dts/exynos/google/gs101.dtsi       |  28 ++++-
 10 files changed, 580 insertions(+), 12 deletions(-)
 create mode 100644 arch/arm64/boot/dts/exynos/exynos7885-a20e.dts
 create mode 100644 arch/arm64/boot/dts/exynos/exynos7885-gta3xllte.dts
 create mode 100644 arch/arm64/boot/dts/exynos/exynos8895-greatlte.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
