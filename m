Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311548;
	b=BPfz9iwgGhXSTTu7dVM45vlJP90dZGw6X1LgP/edyIUiLUcyXGwbS9u5f00Egk9O+IDF
	 no06BUeqdntbqZXw0GiGZHDtdlL9o5LqljkZlR1ljrr+3RfvrBLS6ND2f+7akQWEoB4i6
	 K4CDT5185ASQHxH2hLiJFVzKI+56FsdZblegCMtdg2YRdO1s0pH9JC7MGYNI4x2YkA5cH
	 jCql9+UI7VbPqmeKEeLyUGXLKYfAGl8rtMoBhag5EUTa/NddcfySQu8Yjz2YGbOxNhm7T
	 /6c6dbV8urajcATvsjMUjGfNS6FVzLeH+yzJ89lu+XdLWKNCkdUinPPeSQTs8qOhYWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=vqTyRtIlysX0G1B47PKk5CU2zOzpbZiNCjvi31351F4=;
	b=N8gJAsXAeHlM2W1mvESwnQhkoO+F5qwHiGKO0KTBujaQZGBj4cOxnAiR0UfUjaz1QxzZ
	 sVxJO8hxXE2v4DCIMNx/5KA8cb5E1ZGkdbA00ALuHcm/GiX+jALidCFAvH7GUbpWOLOie
	 JMuQKivb/YWQCDIlmg36zevA6cJzlISHHyy3DeXH2kS3TiHhULMpXSMeBTtlJ5aa+wx/V
	 iDzZMaxYA7om+hAP1iDXDuIWidLgEv6xH1rKE10evWdDMnSvpJi36hgdkZzCpb+1AFF/w
	 hEy+sdaxa6RoGL2YpsiF9OWHgiPkyejPwmOHJlc9IqsQL7YBTQVV3z4+cmg9fEg1PxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBuQNEzz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EE8606A322;
	Thu,  3 Dec 2026 15:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBuQNEzz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3F41F00893;
	Thu,  3 Dec 2026 15:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311547;
	bh=vqTyRtIlysX0G1B47PKk5CU2zOzpbZiNCjvi31351F4=;
	h=From:To:Cc:Subject:Date;
	b=oBuQNEzzfzdhrgGuVmBA/mqDPM5std+z1Ai6fpga8TLvNfr9eSO6JfUsHTPVboq+L
	 NgOJrcOGrk1WD/UJJHmBRffgnMSANd9sAN3ykXYl4sYaWbYiifEF1R6ya6YytVbixQ
	 FUTPBURbmVyPPB4NZ5mFXLRp7G9HvA/gUE7c4WnDri9f/tTk1Qz4157LAeJa7GpYF0
	 rdrifakw3EUX+0j/BMGJlnipU4tP7eZOv8kiis2KbkMS0DmN/49CGDrwCGgQNn/Kcy
	 FHWeUC2rAyHoDxvAsP5081yGcDJUAiYX7tMaqIG4t1pA9LkrH9j5dVdyDgFOsuyVsa
	 j66xjZZ2xBUYg==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: soc@lists.linux.dev
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 1/3] samsung: drivers for v7.5
Date: Thu,  3 Dec 2026 16:25:35 +0100
Message-ID: <20261203152537.145637-4-krzk@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1315; i=krzk@kernel.org; h=from:subject; bh=SQOymlbz54bLsMkajsSZrTeoj5y1KEa6+b84Kv8KeZY=; b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrEYnxkSoSNQ6XGffPsTT0E+aW4ury9EVnjP3+E 9Vp5+apgNmJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxGJ8QAKCRDBN2bmhouD 1441EACDBqqYoM/+m4vqUXlgrLUe8iXm4cQSsc9c1R7GODreXtQHXjCbdJoE4FcMIBM6E6sotX2 wbfH+Iqti+wj0HKSvNxBLUTGSaACiQrtzLi9DEUGAazDLRVOPILZnrUPnq9e0sFBSEj/DQp+6HO bIxQxHhktuKqSoearc/3oQDZe0nPMU0agamQNY4iGnUeqaGD9KZNTD0ips7lZ8AqbitIrj3QVUo 1iJ+HMKrfRAKBf42GP9/SuDe/PdlEAE4jsWSdY4uTNUSHb1kjxRkcrjIiieMwvzwNUbM0wQwY6/ 4+L/tbY7H1MsWL+vjeIKAsOxIJ5QFxQIPEQY+paDB7IQinboQaY+F4nFFPXZWaGT7Mptvtw1K7k hbDwMigfs8Ge2BtgK5Ul/DntYp6GymmhdTu74z5S4F0P42ZHESlC0xIENnZz2kaIfr1cGqLw5LT x3IvUUd/ILvHUVHSfwTqpQWV8qA0FIfJfDzmoQGQPPtpOSQmrCUh2sI+5r3N+fEbP1Fkq5ZVe3H uuXRxopZMAWQ2cbHcjmywyEaS5FUXTe5ORmgMUvT4eADazK4860neGHH4L+UO84slGuX+Y65A/b TieVIFxaPRTN99fz04UbkjlpN/vudgHLxEBZjL9J0RHNR0+3Pkr5YQadIz9UukmzGKdj7Fw5i3w cf4GmJaiBB+s4LQ==
X-Developer-Key: i=krzk@kernel.org; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Transfer-Encoding: 8bit

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/krzk/linux.git tags/samsung-drivers-7.5

for you to fetch changes up to 45c8e9469b692b45920d2a238003a5f8362b05ac:

  firmware: samsung: acpm: Don't use pdev after putting it in acpm_get_by_node() (2026-11-26 08:20:41 +0100)

----------------------------------------------------------------
Samsung SoC drivers for v7.5

1. Document compatibles for syscon/sysreg on Exynos8855.
2. Correct error path in firmare ACPM driver interface exposed to other
   drivers.

----------------------------------------------------------------
Alim Akhtar (1):
      dt-bindings: soc: samsung: Exynos8855 SYSREG compatibles

Krzysztof Kozlowski (1):
      .get_maintainer.ignore: Add Krzysztof Kozlowski

Suyuan Wang (1):
      firmware: samsung: acpm: Don't use pdev after putting it in acpm_get_by_node()

 .get_maintainer.ignore                                            | 1 +
 .../devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml    | 8 ++++++++
 drivers/firmware/samsung/exynos-acpm.c                            | 2 +-
 3 files changed, 10 insertions(+), 1 deletion(-)
