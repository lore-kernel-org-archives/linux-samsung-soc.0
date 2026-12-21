Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859643;
	b=3eYi11+AwLvmNGEm8lOn8KOhcQqfol50Bic4tbMeGggVAUvb2kPPzb9i0JzxZ5N763kt
	 YOYA8P2SjNYOt1LtVj5T3PoGZ7pDOlAZpstoW/Y65JNsu9DEvR0W2pvd5o7kX3iSMH+Qp
	 gZtlE5M6Tbw77FVCnT4wSOp7QEPjnoC9TWdtUrQP19ouPoMdIPtU7lTRrWLoqEiyVwDbl
	 owjvq21et8mMOEqppwlqwrjZgAfSwXwmL9hTB94lacOLfPR3naC834FtogzMsBgiQz1qm
	 WT2WQlHGRrTnk5tB8JU4jqsK+3C+jul4b70PLPCdwwzlWQ5svJEiQbxlHyHrWr/IlKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859643;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IMafA1uvJdfw38j1gUxGE8gS+/hiWh6GnE8wZTGTVsU=;
	b=tb1ha3t6FrgIyGTdGkxKMpYzHZOZnLaP96WCpVY++PedSjfD8SWNFmoY8pM5uQ0KuH9U
	 6ZFV6iSq7RI7ec1GKZNEya/vSe98/V+i/VnJ+XfzJioJB1GkrE0nef1jCTEts7AnLGyLI
	 lIsl+ZuDnx9jiemN9n9HjLxk6NxgOr5zJU0Ox1QKnmA+oMNGPD4UGuH+Mrn94rSm6r018
	 SQ6kw1sNcqDbZQ37i1tZYUmP252dSUJMCKjqdHsvRdzoobvxZrx4aN2dhKza/v33WcX+/
	 eZKezJf7L/r6YrZiB7/8QJAB5zGMdyZM9mpnf9aK4kulFgAlPQj2PQJnTlOvqKPF2TQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFcpI7Sp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F45D606A334;
	Mon, 21 Dec 2026 13:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFcpI7Sp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859643;
	b=UTYrYOB70WnlfTYFbZlnINvopWvXBLdKNJpFj7vb4kEzOS9a/loHaMSoqgl1H8WdFUP3
	 vlOm2sLEziRDNjPQaHeZ6j4aap2Ec6+tNPtJe4elVUpHTb9WA8L6wTgDU/Ef6t6WRRD9i
	 yDTCINTv4jdPNHN/EHBg4U2ikJqVaw7S4pUwWkYE5GAwGVGoE0EaJcA+2BN77csWJk5FX
	 aT8kRhWOE8USccXNZo0yZrWu5F31lA4UPycsB+e/bLrXkxL7cg8NBbotueAjuAd+xDjJh
	 b2j8//jGytdMjgZMSCPeURvW5d++HdbDTnzCzCzpk0iq65HULDi3scMTy8PFWLDge/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859643;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IMafA1uvJdfw38j1gUxGE8gS+/hiWh6GnE8wZTGTVsU=;
	b=dw0WkR2iygTByaGq6CyE6pR49XJLWGWiyviQDW9YpqTbyxAvY1vB21ThhLpCTegSC283
	 r/IsG5boXnwIEWTwHc/ed9oazfajKF1Zl8OmmvmFcF2Wok+gPqtyTFPku/UfDPvDs+qZV
	 n1lfrwpuwiOhL1yuWKOt6s5UPqU13e/pBRxID97SwO5Z9CeCUDsg12B9aWgjJSjXP2byL
	 xlaYdjbtI9Js4ibrdE+PA4SKTAubsuIZ1Q2lQhRqQNmQPCP2ZvRk5AuKvHRY4EsLq2Nvu
	 7B0couYYXMmZNs+qB6kg5CrGKArftPNxDZ9+PFEo8IsljtxzDQVjucyJZIk2IkPyrbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AB71C1F000D9;
	Mon, 21 Dec 2026 13:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859643;
	bh=IMafA1uvJdfw38j1gUxGE8gS+/hiWh6GnE8wZTGTVsU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=fFcpI7SpmjSyU4TnyM5l4FtkByeDtQ6sxjEWCe8kpsE/lb2vU062YtOiJx06lpOOy
	 nT/auSK6sXt2Owk2bw1Hv1yllBwIrChoLkQgZo/LwsSAbKIzlaVjQaZEOfc5HURj2B
	 5Qj+Fv8EQzHwot9nGfewHdoDtXvbkEEnakYy/Bo0MTZey6guJJ/3SqZGQ5v2XNaeJR
	 +CO2HC7/3748zDuwS4AzveQYj+qOdiWmwx9lEAS7eGwZYg9Oth1JYnKnBz9k2hF0nT
	 vKH7++TzNyn+V+b74iuyqO+pTfA66ZjxmsCWC0Lh6L/iWGK468ZKPxTCS9bEMLuHqb
	 Dz8E3SodUy4QA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D0AB56272;
	Mon, 21 Dec 2026 13:27:22 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v4 0/4] clk: samsung: exynos7: Keep peripheral buses
 accessible and expose MCT and AUD
Date: Mon, 21 Dec 2026 13:27:19 +0000
Message-Id: <20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42RzW7bQAyEX8XQuVvsclek5FPeo+iBfxurje1Uk
 o0Egd+9G6WHuociFwIDcD4Ohm/d4vPkS7ffvXWzX6dlOp+aKF92nR749OhhsqY7iIAJIAZ9+hn
 85fV0Xig8N6+Go66BLxZMkEV1lF68a/7n2ev0srG/ff/Qy0V+uK7vwD8bs/+6tKPrx1onvHjQ8
 /E4rftdVBAlJ6oDl3a9NzTOxLEMTVUnsyIOZUPxqoeWdb+T7AiDUdaYDEtGl4wmlEeC7LGN0SR
 KvHeVIbnXEa1aKqgRUY2KqJCVIRYQLD1gpXtXC2TmOFRQLgUYSulZR28UYxbinFjrMNy7yIjA3
 dmgaMpACQmxj2xMkmrtS0sfmbv31g7Tsp7n1+1B17SV9IlfXFOIgbNAtcFQkz48Hnl6+tqq3ah
 X+DQJGimPydljw2X4l5T/JqX/kXIjSVbCsSWjeEe63W6/ASq5tN6MAgAA
X-Change-ID: 20261220-clk-exynos7-peric-mct-aud-db6abcc9b5be
To: bmasney+clk@redhat.com, s.nawrocki@samsung.com, 
 jbrunet+clk@baylibre.com, krzk@kernel.org, conor+dt@kernel.org, 
 sboyd@kernel.org, cw00.choi@samsung.com, robh@kernel.org, 
 peter.griffin@linaro.org
Cc: linux-samsung-soc@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859639; l=2413;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=/QGMBT2YOP6bF8e26wxwTnsekeCk+EgkUJ6Qn4Et9+E=;
 b=YoirFUDfWjIcYEcMmaO9RS5HQIlR2hvbcA32t6JRxF7TNJCicMSUErcfCcnQt7mXd63dRF93K
 t0sZmnSfij2CAx568001jk+O8Q4kkkpbbkPew55pPRxyCcQMvaMgmbB
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

The first two patches protect the PERIC and PERIS register buses
independently of the new clock IDs. The last two patches expose the
MCT and audio clocks. ACLK_SRAMC and ACLK_ADMA supply the SRAM and
DMA clocks used by Exynos7420 LPASS [1].

[1] https://lore.kernel.org/r/20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com
[2] https://lore.kernel.org/r/20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com

Changes in v4
- Rebase on the four Samsung clock count cleanups [2]. Update the
  driver-local CLKS_NR_PERIS and CLKS_NR_AUD in the consumer patch.
- Shorten the binding commit message.
- Link to v3: https://lore.kernel.org/r/20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com

Changes in v3
- Split the PERIS fix from the MCT and AUD additions and identify
  both the TOPC gate and the PERIS mux change in the Fixes tags.
- Link to v2: https://lore.kernel.org/r/20261220-clk-exynos7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com

Changes in v2
- Register PCLK_MCT only after the binding defines its ID.
- Keep the PERIS bus clock enabled and save its gate on suspend.
- Size PERIS and AUD clock tables locally, preserving existing macros.
- Link to v1: https://lore.kernel.org/r/20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com

Sashiko flagged issues in v2. OpenAI Codex (GPT-6) assisted with
review, code, commit messages and local testing. The changes were
built on v7.4-rc7. They have not been tested on hardware.

---
Jiang Tianyou (4):
      clk: samsung: exynos7: Keep the PERIC bus clocks enabled
      clk: samsung: exynos7: Keep the PERIS bus clock enabled
      dt-bindings: clock: exynos7: Add MCT, AUD UART and SRAM clock IDs
      clk: samsung: exynos7: Expose MCT and AUD clocks

 drivers/clk/samsung/clk-exynos7.c       | 29 ++++++++++++++++++++++-------
 include/dt-bindings/clock/exynos7-clk.h |  4 ++++
 2 files changed, 26 insertions(+), 7 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-clk-exynos7-peric-mct-aud-db6abcc9b5be
prerequisite-patch-id: b3e628d73c01d6436eb36db739723e07239db0b0
prerequisite-patch-id: 481eef96dfd146c066cd74bcb7d48042b64526f7
prerequisite-patch-id: d6ddde68f2ca442a2445ac9edfddaab7a31acf88
prerequisite-patch-id: 7d772eeead24c13271676650ada7b1ff54d730aa

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


