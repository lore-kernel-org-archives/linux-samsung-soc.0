Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813293;
	b=yvg2TcMosG86DES58k/Gku14IbWLiil87u6sfCkpn2+OiBBh0GLXZb5IbMmpXZXbBvUg
	 bCafEA5yOBRMr2VAbN5PDmH53XNZP5ndGxD2n9yp/qeNQ8CGCiCwC6zFNR7kis6N6MbhK
	 8VYDh7Nu0YXTAeEc4FX0iVpTQaeo+PPxxHxp6ZIeguGzOcFFEXcOXh4GZjJ1dzEFBlibA
	 krFqcqG2QYQ0GQX7HLznsZLDxv2Wz6fXnDdf30J43QLOO/p0jAejPPQvISThpcJck72a3
	 TbmPNFrLpsUYX0urwfnvhrdraN63kEp3HC0UO8jhrnmIxjRoISMfz9c/68AkYV83HDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813293;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=hIRvcVUAu3LawME9ZTHyscuCRARZPeTGTfnf76FjZn0=;
	b=FVlgfEEHDS+HtX6JP5XLcLrWgo/L0WQkRJgr30UH1yEzt9l67it2vfLEeF9qVxcmMx7g
	 Ed5uOUw1XdzgKvcAfH+b8sNgAZmkXHvvjKpXYsGPKEUkGVDrCzBWWZbcRNcrlo6Wu28/E
	 eEniIVTBOkwZy+48ogQwCnthpctdAuqrlKi0tdkh3qi22Wg1EITw638UeHQBdlvP3qQcU
	 CZ7bH0wMT4tziNeHsA0CeYUOhF/SZHRdvAuUyHBFLvZd3pBLn0i2NdSbx8AHrhqGv9NRF
	 BTwK6j7Ur4MXMYxUrVwgqe0nMtmheIuGR6Fzz5aomjOzE7gUbVoKGyZw7gn1VNUMkbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2MT653X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A079606A31A;
	Mon, 21 Dec 2026 00:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2MT653X
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813292;
	b=q+I5mLzRAjny+Bo6KFchWHCYrNp5UZAexJRVp/y46I+eF1LjqaKqreWkfAqLJ0F3uF0I
	 vhl+UUB0u7OqxSLueblb7Z1LKV2FQlT+2NqXlVoxywBzOGUavRRETLxDP9LYig1fnICbP
	 XeRt7r6lfGLXFPBg6Po6sdeIFe77pF1lSTiGPfn0n/q9iviJVTqyyak77tvGQlEOZOEqz
	 8gS8SzXVWNaKq0QWvk5NJdt+R2m0GnTyxso5jb5fZ0NAqw+KnpebHMvr9T2EGux1l9G7d
	 worui/Ijk3bP9hjkg/NNO3xWIRfa9pnUZjHrOxdc1IDRs8bC0QYxs0yg7SO2VIKSf5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813292;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hIRvcVUAu3LawME9ZTHyscuCRARZPeTGTfnf76FjZn0=;
	b=OBwiDRb2ZhssNVQh4mrF0Sal/FpMtLuWgvRa5ZpK5vxvS3hdSfsHjq4sb/rHtPGRO1gl
	 N4P1+0/Yld+PeW1HxUHtIIjnCTMS2vxXBRNEzrWdxguZLHCCKjIFvTpoZZyGKRUxWib0J
	 Mnoj3eI+4/qN9ge3mZVOOldqABdsy4wev3NSNL4ect8IfAFuFRoP5+w5FQrZI+HrOh9+x
	 YaGroCPBIHikGtzkNuSW0VDy8Xrl+4tlQKD6GcuSvd14xE/JjYFTpcrGCJdrrg6+ifHCC
	 4gwEyg+GcfusalG7q+kcYpJp8C1HLno9d/Wz1B7b3dKSIKcvZxRWAGupmSnOeI+Cumw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5FF7F1F000DA;
	Mon, 21 Dec 2026 00:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813292;
	bh=hIRvcVUAu3LawME9ZTHyscuCRARZPeTGTfnf76FjZn0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=F2MT653XPEvrbLtLFYOBOwb9YD2LY7l6kx7UyxIIFeGr2jtfICSttgCfCEHYfqJ9b
	 lylhryoxvmJC2pC/GdyeqnC/WU4oeWAWWxu8+5mn+QMGUmb5m4TTneXL5IIJOCsTzO
	 xh/nmZbzm9ysTfOsSDKHps5EUdBj4wbwujqM2em7D1awD3EvVgfetghMGng3dh0ClP
	 ISleNPoxd5sO0obGVuWASkZXZ1IjekioapsQwf14ZLmJLI6ia2Nyy7HN40aWLtQd6/
	 zCn/fovNIzzjuQVSrvH19R55oSC3HXW6Tp6Q8sWolfx/4LoQDQNOfufQD6zQyT3Chh
	 wwo0OSlke1Gzg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B370A55E2E;
	Mon, 21 Dec 2026 00:34:51 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v3 0/4] clk: samsung: exynos7: Keep peripheral buses
 accessible and expose MCT and AUD
Date: Mon, 21 Dec 2026 00:34:49 +0000
Message-Id: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43Pz27CMAwG8Fepcp6n/ClN4cR7TBwcx4VstGVJW
 oFQ351QdtiR4yfZv8++i8QxcBK76i4izyGFcSjBfFSCTjgcGYIvWWipG6W1BDr/AF9vw5gsXMo
 uQU8ZcPLgXYOOaOs2jkXZv0TuwnW1vw6vnCb3zZSf4N9E5N+plObXmHCYGGjs+5B3lSTtyLK1X
 Yt1ad/4xqOxKOu2pI6t97VjXYunfgopj/G2PjKrFXvj5lmBBDROd771DSnaH3sM589ywqrO+m1
 JF8lsFSPLwhn9X1qW5QG6ssXjagEAAA==
X-Change-ID: 20261220-clk-exynos7-peric-mct-aud-db6abcc9b5be
To: jbrunet+clk@baylibre.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
 bmasney+clk@redhat.com, robh@kernel.org, peter.griffin@linaro.org, 
 krzk@kernel.org, cw00.choi@samsung.com, conor+dt@kernel.org
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, alim.akhtar@samsung.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813290; l=1764;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=jbAiPToc3hImCfFPrb6mPGbuOvP+19HwHO+EymVm8rc=;
 b=ydUdWvovhphYtMFqyn8EsTBUOQyaiK7IkTSJIhC8RCtz5jOEjUSmLlvA3WR/qsTYpaKfsmS8H
 0ZxYG9fEHI6DlRpQWxC2SGFvgiaIEqN9Ft/6d3U4g0UhUDTlGzgvZzD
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
 include/dt-bindings/clock/exynos7-clk.h |  6 ++++++
 2 files changed, 28 insertions(+), 7 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-clk-exynos7-peric-mct-aud-db6abcc9b5be

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


