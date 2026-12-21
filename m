Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859643;
	b=t6BsBeSY5xKwZ8yLH3eTGYMM9WDZU6pQLdnRtONhwYABtOQAUm/Rro15gVc0VJhC+eW+
	 66uzmMvcH1UzX6g/qXw2jdtPtg0R1jqD8aaAoA9SOEPyMmeXD6xz74gc2XAZRMyTvHe8A
	 NFb2Nlixzx0JQ67ONCGRICJSdVBe+kR5WGAX4BuoJdVk/vliCylfbYr+SA3u53IkLzpNw
	 dTQ8lYPecbw75Nmq6mkOT6Nbei3o0QlsXSLOQ1Bm+X5TJ34WRfqZQ3BCVQ6j9iHYlc1VQ
	 NOiz1t3GV9J4YAJXFOheld1bqlPgkSFbTde8XKfSs16WSG2hO4hTwx/gGs9/Gg+q03g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859643;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=51XmdW0Mnf+Eo/core69tR+oJ8fqbM0s863H/FovC2s=;
	b=p9EiYtBscauMQwyWib29/utP1DJWbmxZ3/jDJB/+IjN9KDLLWX/b6oPcx3m3Ld+VsKC2
	 v/QA6Cl8BqrV4g00rkUAE5ZNl/6Q507tdq6mf1VNBo7WwqQD3CZohaLAlOscTg5aecFeu
	 PAlpEuNm92Y3gTDVGemh87qvEyNJ3fxQ4GrdDV64+OC5XELA8R+leV7cD0udFYjhV7Q/b
	 YnymL9g5IZeeHxjkLERJ/9c+8gXdp1fC/vFYc5qPaXZm42Pw1tOp9+JliaHrovHi4wNrX
	 5KA230ef7VbCFPuwjCilTDMTHc5tKLLpN/NGDGxFecYeI9he56Ppg/RcBLg4uDzeGDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lg9OI9iI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C09F606A338;
	Mon, 21 Dec 2026 13:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lg9OI9iI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859643;
	b=GgFw9bIdagKVQ2LpGq3t4y62HWKfS0hWVLu9fxTjp838le00IVlWcJr7B4tmPghCAnfL
	 OPrfQUBomwEHsCt7aSucjavXlyn29XEqku9BNvmJuFc+LyvgOib4eCIcLFMTKuCvdfgBs
	 T+qGY0dfvTB5Gw5RUUKekR/5ovMsMBOHYPtlY0jBuurUx0gWjFY5iS1wfhgflVXGFWPmz
	 6R29MqmAkJJLrkUfepD8rTYrryG3jeyE4WReVhvHbpjzkQF9/I8KesPDzI2xHQtXBKJC7
	 UXKNtmTrcxdST2qtmbI0eZ7qBSnVlbx4ftr3tq0yFwm6Pdf4ad6p7z324x6R7SNX45A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859643;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=51XmdW0Mnf+Eo/core69tR+oJ8fqbM0s863H/FovC2s=;
	b=SQK6S/Bickvqy1UOC7m1BYgYZubtWnkB2Xus8RCRgOsB/QqvGuJ3JUrkgt8w+TLzRDzV
	 bUH10LFqBmyuRnZkuls/hGRc02nLlUneUYpdIf7zIrwxsy1OrkIFRv/25Vy4YU6wrhAGg
	 d8MXLuOYQea0SYpPqxpDeEJETRPU1m1XH+DMnhOtUfssAUiCDkrRDn5jHv+0C5MDbSHIP
	 QTzbuhJotkDHylvr9PO2EgulhBrh8OR4VSg2K9RrQLXhZd6r4Z99kUs73nmVv5NTYizPy
	 lzEr/NXtLvozLWsyIl6uWoaUpbgVQ3zRGR/+ouXEkOQfqeCOvdaOz8Nz2qVBfNY194w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF7CE1F000DC;
	Mon, 21 Dec 2026 13:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859643;
	bh=51XmdW0Mnf+Eo/core69tR+oJ8fqbM0s863H/FovC2s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lg9OI9iIfry+Kt0bBRlz8FdXrJGBMa8UaKKW3GpmJZBPivUd/7wclymRVEGQPF6PX
	 Yqdlo1byFivOdVaYwYjcGz5M2qtyYtyB6rKbwcReWWpBduW03B5b+hPR2X8CtaEuGz
	 EZRJ5LEv9tQpmk7qoQpzZ//rRYcXf3K55XOQGLjTEAu4FXCdk4afKfuWmLtjPfu62V
	 ySq1FaHQdOydBi1EEoTm9C1uUpC0H4qDuEa/KjS7fu0HxyYK3FT1NLIpygoeZ+vteE
	 fIwSAkBrLyaMHs86OqKbXNrh3vsOVpusfSagIMGH6YnjGMgcTUGHjPr8i87rMsnB91
	 PO9zG6JOHKaUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D2045626E;
	Mon, 21 Dec 2026 13:27:22 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:27:20 +0000
Subject: [PATCH v4 1/4] clk: samsung: exynos7: Keep the PERIC bus clocks
 enabled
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
Message-Id: <20261221-clk-exynos7-peric-mct-aud-v4-1-9de60e4c7917@gmail.com>
References: <20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com>
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com>
To: bmasney+clk@redhat.com, s.nawrocki@samsung.com, 
 jbrunet+clk@baylibre.com, krzk@kernel.org, conor+dt@kernel.org, 
 sboyd@kernel.org, cw00.choi@samsung.com, robh@kernel.org, 
 peter.griffin@linaro.org
Cc: linux-samsung-soc@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859639; l=2134;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=Pvo99Ybq88o41ea5ovDNqRQUVdhowYeFy8d1FmO4Ux4=;
 b=/3PvsPl12pi+iJaWGMThIv/DJfqipXMYO3rIx286xiSiZa78KjwKjEmcFIQbBLIl9sgS2WmA5
 oHMnVVbpIJ3AxuV/MSDQwfOqf6q/mueFZQkkSO/G0cdIOYnHeXxHMCh
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

When a PERIC user mux selects its bus clock, releasing the last
peripheral clock (for example, when suspending a UART or I2C controller)
can propagate a disable to aclk_peric0_66 or aclk_peric1_66. The next
register access to that CMU can then hang. Skipping unused clock cleanup
alone does not prevent this last-user transition.

Keep both TOP0 gates critical, retaining rate propagation as for the
other bus clocks. Include their enable register in the TOP0 sleep state
so a restore also covers the two gates.

Fixes: 3f54fb1e09da ("clk: samsung: exynos7: Correct CMU_PERIC0 clocks names")
Fixes: 33b8b739ef5e ("clk: samsung: exynos7: Correct CMU_PERIC1 clocks names")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index 99e3095..cea010e 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -277,6 +277,7 @@ static const unsigned long top0_clk_regs[] __initconst = {
 	DIV_TOP0_PERIC1,
 	DIV_TOP0_PERIC2,
 	DIV_TOP0_PERIC3,
+	ENABLE_ACLK_TOP03,
 	ENABLE_SCLK_TOP0_PERIC0,
 	ENABLE_SCLK_TOP0_PERIC1,
 	ENABLE_SCLK_TOP0_PERIC2,
@@ -347,10 +348,16 @@ static const struct samsung_div_clock top0_div_clks[] __initconst = {
 };
 
 static const struct samsung_gate_clock top0_gate_clks[] __initconst = {
+	/*
+	 * These clocks are required for CMU_PERIC0/1 register access.
+	 * Keep them enabled until runtime PM can manage these CMUs.
+	 */
 	GATE(CLK_ACLK_PERIC0_66, "aclk_peric0_66", "dout_aclk_peric0_66",
-		ENABLE_ACLK_TOP03, 20, CLK_SET_RATE_PARENT, 0),
+		ENABLE_ACLK_TOP03, 20, CLK_SET_RATE_PARENT |
+		CLK_IS_CRITICAL, 0),
 	GATE(CLK_ACLK_PERIC1_66, "aclk_peric1_66", "dout_aclk_peric1_66",
-		ENABLE_ACLK_TOP03, 12, CLK_SET_RATE_PARENT, 0),
+		ENABLE_ACLK_TOP03, 12, CLK_SET_RATE_PARENT |
+		CLK_IS_CRITICAL, 0),
 
 	GATE(CLK_SCLK_SPDIF, "sclk_spdif", "dout_sclk_spdif",
 		ENABLE_SCLK_TOP0_PERIC0, 4, CLK_SET_RATE_PARENT, 0),

-- 
2.56.1


