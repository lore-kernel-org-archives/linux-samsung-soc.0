Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285782;
	b=glPI0hQm8B2Mrh7ZbPeSTB8QexI2C36H2PWrHf1dx70JmwgA26SltHxPedKoA5I1P+1/
	 KfBzzEgVsfkn5iFymHIR0cApZdez6QTSnqft0l9PyO+Nm5RgB5+tup7QzkAlzaO55BUqF
	 4w2eVCRkRfUcwlPGfRU6RoUukSDYFzVnAiNAiWLHLBiE2UddLXhXs4tze4RhrRIrx5Wug
	 SC/FBKJefPwrXHGrzj8OIwlJ+GC5kXJmolqM3oP8NlGx05OJN3HOOEF/Bsj4Q1LO+/dpl
	 oBrCkHGWJmkg+IRFVdfHfu+XZ4DCJXif66ObtmqVUQyLlF81GzVzNJywy+t0JADa03g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285782;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=HXtUexefPTZ6JGMPpwftVXQGnItGdjxzJT8fE9kn2wM=;
	b=VdAqJG2ku4Qaq8jsjiYuvB+qlDWOhf9oR94ALUZ/aRD1wu82kKmMZkAnt9J8YKA8eJp4
	 6c8Mw7bAAbsx9YrH1RxThL3TOQXMGLJ6YmqZ38xDf7lchQQFUdUmYJI4/qAeUUpiI/mnE
	 xraKTffpkffT5cD4BHDiBFZWFINIgler52Oujpgv4ZEy7pnIuke2XwEO2VbL9gd9wonRp
	 Fcb8csTm/Ujx4Eceb7NzKmKZBciE4jYoEAtyUcqcXHOnn655e4bgiZD8DoWZZryxZNZNK
	 fNplUhpvnBy4z+HKgFubahZ1hbNoBn84LnBv/rKUjOdsiI+bCgTKILjVVgSm9af1A7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc0KglpM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC10606A331;
	Sat, 26 Dec 2026 11:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc0KglpM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285781;
	b=veKceQFX0F2SsbGixlJTsGbg0MTwvlCKSOVO+qTKaUaiijgxEx6mZO1qnYfCcDFVzlMl
	 K8D5IZR9sRpICPsyAGZI1APL1Ula0ogS58tXIgPXVztEgQxR4KFWGDrdYxoOcYKkr37WM
	 KJLk/xFFupGaWFOCO1cNnJpQHNjutlRD9Df19xPl1RLLukbzIC6HUx4k/88m31QEZLWMk
	 8WB/X3LoS3wyzq4oxOjZ0yc+n3GoEFC1pB1qPk2+MV335DHTq/Vvgvwuq1DP0ZqfNnigM
	 3ed8A+o3ZNF+J/yHLaLF7N2a32++z+NaRCfD7ncOlET8Os9qk5sQwPuerzAKnYiiGRw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285781;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HXtUexefPTZ6JGMPpwftVXQGnItGdjxzJT8fE9kn2wM=;
	b=UF3BMLOZh1B7zGT5Zog1HGjTC3M07nYghxSmAZSy8q3M75NDfCD1aZTLbshZbFqkoKgE
	 QVbL/sMXpKrRejTs9sa3ufuntkeDBsxd6khvULGbBFDGQfpjLbhcq5KxLtw5saSVazgRu
	 hGgaJHoVnTFQMyJkyhlxxe1bHxzdtrQtbdrXp7Re9n0HVP3PzIHNecPGWCSePAhIow8hc
	 bMxxkfW9QN1ZyrZVO309lEJ2ozo8qskqoQQVv8O+qOHn3Qii9XBk9uRvQYSQX1oyv4M1f
	 XnTU8aKvxUAaTqgOeXYJVXANajjtZqHqiXInvTXCQVr5zSTYBzWSIFxe8FfPLsv6TTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C2921F000DC;
	Sat, 26 Dec 2026 11:49:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285781;
	bh=HXtUexefPTZ6JGMPpwftVXQGnItGdjxzJT8fE9kn2wM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=gc0KglpMmgYaFDOzjevtL8+NjMIEn1KUsTIowCCqrO/oFiVEoO/lsD/LX8Zk8a2Xa
	 NM+4si0rhdskGc0MVEHkULneu59/lF94TJBR8blAfgULvBIz1tHbv+5ScMp0h6cNus
	 NqtYYjb4LGOhMEHnTJckZ2S8ZcNf2Cgu0ux3FcNP/Bolk8tDIFH3Sy5bowrPul3kHe
	 JUh93cGM+lH7+gEV7ivwciSynurNDec+lIkx3ELOs8dJxgGJuxA5v4OnoJCHg64Ou/
	 qV2iAhxijdOqZH8WmC7ftvO690lvI0L/Hhp+T77M977569PPCjpxxeacwqB2JHMH29
	 nX18jCnbJjKMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CD0F257C69;
	Sat, 26 Dec 2026 11:49:40 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v5 0/4] clk: samsung: exynos7: Keep peripheral buses
 accessible and expose MCT and AUD
Date: Sat, 26 Dec 2026 11:49:39 +0000
Message-Id: <20261226-clk-exynos7-peric-mct-aud-v5-0-7487c87b6e8a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43RzW7bMAwH8FcJfJ4GiaJFO6e+x7ADv9R4a5LOd
 oIWRd59arpDswFDLgII6P8jQb51i8+TL91289bNfp6W6XhoRf9l0+mOD48eJmt1BxFKAohBn34
 Gf3k9HBcKzy2rYa9r4JMFk8KiOkov3rX88+x1erna375/1MtJfriu7+CfH7P/OrWm68e3Tnjxo
 Mf9flq3m6ggSk5UB8bWvbdinIkjDq2qTmYoDnileNVdm3W7kewFBqOsMVnBXFxyMaE8EmSP7Rl
 NosTbFA7JvY7FqiUsGktRIxQVMhwighTsoVS6TbWBzLwMFZQRgQGxZx29KcYsxDmx1mG4TZERg
 buzAWrKQKlQKX1kY5JUa49t+sjcvW9tNy3rcX69Huicrku64xbnFGLgLFBtsKJJHx73PD19bau
 9qme4W4Im5TE5e2xchr+l/FlK/5NykyQrlbFNRvEfCe+WsEljW3x0VBoTfZYul8tvW29XgdYCA
 AA=
X-Change-ID: 20261220-clk-exynos7-peric-mct-aud-db6abcc9b5be
To: krzk@kernel.org, conor+dt@kernel.org, s.nawrocki@samsung.com, 
 peter.griffin@linaro.org, cw00.choi@samsung.com, bmasney+clk@redhat.com, 
 robh@kernel.org, sboyd@kernel.org, jbrunet+clk@baylibre.com
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285779; l=2847;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=M/qPsHlxlfrvFq+u+sOYZJCIlqIsXwMn+fW8HJWM3PA=;
 b=k+yV8+pf1AK9JvRGz/bY2ivoIeeGUTNKNEHjlW1zn/k0hRjPfWFlZW/KqOpI3wurbRAyFcirk
 H1vQ+Phh0GVCLSd7w+CKE3kRfaIIhBxtNmVxuvj15jpSKOBRMLj+0ex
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

Changes in v5
- Save ENABLE_ACLK_TOPC0 and ENABLE_SCLK_TOPC1 alongside ENABLE_ACLK_TOPC1
  in topc_clk_regs[], matching vendor clk-exynos7420.c.
- Explain why CLK_IS_CRITICAL is used on CLK_OF_DECLARE CMUs (no runtime
  PM device) and why aclk_mscl_532 remains unflagged.
- Cite vendor clk-exynos7420.c line numbers for pclk_mct (bit 5) and
  aclk_sramc (bit 30).
- Collect Conor Dooley's Acked-by on the binding header patch.
- Link to v4: https://lore.kernel.org/r/20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com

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

Sashiko flagged issues in v2 and v4. This revision has not been tested on
hardware.

---
Jiang Tianyou (4):
      clk: samsung: exynos7: Keep the PERIC bus clocks enabled
      clk: samsung: exynos7: Keep the PERIS bus clock enabled
      dt-bindings: clock: exynos7: Add MCT, AUD UART and SRAM clock IDs
      clk: samsung: exynos7: Expose MCT and AUD clocks

 drivers/clk/samsung/clk-exynos7.c       | 28 +++++++++++++++++++++-------
 include/dt-bindings/clock/exynos7-clk.h |  4 ++++
 2 files changed, 25 insertions(+), 7 deletions(-)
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


