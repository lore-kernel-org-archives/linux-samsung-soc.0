Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813293;
	b=PmF8cNzf2+W+K6yGPrMuk1t7uCshI3HCjRGr/IsGLyT3Llh4fJ2qt6Ov3sllba0UNzt3
	 jfZpyoCgwUkk16X6LPlfwmzGLJdrpWdlS4qhaRFTxpHOmPGG5nrXIBdlsQKdomfYzUWR1
	 WVPK/joi+wjBRt3mFP0rCC0ZFubsqUldngvA6dcd4b5Nf+JDPl4nYYmv0wxJTGqSSuK6W
	 RlN659OdQ+9vwfJB23CeMxLLA2Q0l64RXD3H0JGnkoIPAHryRLpUZvH54M3a/67+XcYnz
	 olCuwSjBQvS3RUrjlKfIL+s7MazMlgnZmJvSQwa5fOXVaTfL7EECFB8df6wccOYGtvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813293;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GdvwrBVeu3/ZPSGSArXLz6VqxL4Evtok88N7So31Q1Y=;
	b=S4uTg94ssVKy3ie/o8PpDbsiOTDqziVAssRXbkG8ghYuOP+mNovNxECxvSzMR93c8n8j
	 j8gtXa74pTiSYh1NHwq5TNOpqU3FeTKFi26nLPmtKugGsFbpmw4dOeMiQ/7YSwyJdiGOq
	 w5BMpZ5wR9cVoaHabo/zoWxY40Q3BsLW/D7KAPIUz5l6iqmq1SiRXml6zDB5BA2fshimy
	 RoQfn11nQR8VNu4mTnnwRv0yG5egII+tV1Gs4RhsXeLUXW8HfPMazJvnhUDH4CPTrWb2p
	 DYJMIK9jLE9r/VJiSH2Y0CLMc1gn7tJHH0ThvBZKJu3HKr6zkMaNWVuxfGdeDND5F2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyJ6Nier;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8C9606A33F;
	Mon, 21 Dec 2026 00:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyJ6Nier
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813293;
	b=hGKGTJJVMxkP3+wVwl4oaGEKWZhmbSzgSKicjHS63DEnQxQNhnY8a1HErPOoOVjejdIJ
	 oLas2VgQYHWqJPEwHWy2agmhqEsrnlMoLh09jEArfX59bwY6rRmeo19uRjD9eIfdgu9Xn
	 oOyegn5AsuS8uYE4T2gS2oGseU0rJqxaadf0R3Wpr8ccO43MEkQM/vR6ef47mMzva59ue
	 JjWK1wPyw8H7cNg6AMnT8p2YzBcGG1YB18GupheeFdD95Ab7FdfDYeqv2OT+6lWR5zP6S
	 1X+RzjrXEk3nM9YQoznKehNQuKEq5z3yVA4cRMf+lHvHH+btst/hzWMOFYVqPRovdgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813293;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GdvwrBVeu3/ZPSGSArXLz6VqxL4Evtok88N7So31Q1Y=;
	b=wM5o/BGfinGEtrt1tjNA4fZV+bp4FAD0F00fe9Hzx4RVP/7/oRTSuTRmPxlfJjtKn3dn
	 P8wagUUyiDQKuFdRkz2iN1HSxsbpxAtXgTHUIf3wuEHIud2jmdvhCVyifMzMmsjtvUR1A
	 3dgOxw/yXDGcnOB9JbPTfZppEym5F+l4gCQeYH8iWcnCdZ74zOdnQn93sOQtcHfC4Yhkc
	 owesjKCmqCab+H8z2t+GQSaMELLVZO9QH2netzn2SseRBkrxQ+MDqF+OCgWP9VPUY6R+d
	 ld3hUGsoEEgoPB5LL2xuT027TjOK1ecdoxdu5dVsbIoZmacGQi1UPP0FDOfvIASJACQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED5651F000DD;
	Mon, 21 Dec 2026 00:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813293;
	bh=GdvwrBVeu3/ZPSGSArXLz6VqxL4Evtok88N7So31Q1Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kyJ6NiersstqmbXLmWz22h1cm/DPJwK6nfr/m5yUjARFCvBGNR8INsT0YmqiU7fzv
	 It+S9ej3O9/O84APTAT73aGCutPLRUHyAVzK5dZKAiBshngNO6XYU2/k860m0BDyFF
	 7Q1H2i6xofCKr14rIIhsaDjzFi77WCjR/F0zdE1Z+04lEJ55+PLyvT51V8k2IT58vo
	 DcwmW6at9o229vriUAIwMLboWOoXUWOkxiFA1p7wuyW4/SNd3Imm5aai2JwN9uIRdF
	 wNiZDyVAP46bDX+EURJb2YvYOb4UShFq+P3yG3zYKepRpKprCLRyR5y8DfR8bp+k8n
	 ytS2O7IdUOWqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7725F55E4E;
	Mon, 21 Dec 2026 00:34:52 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:34:52 +0000
Subject: [PATCH v3 3/4] dt-bindings: clock: exynos7: Add MCT, AUD UART and
 SRAM clock IDs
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
Message-Id: <20261221-clk-exynos7-peric-mct-aud-v3-3-b3c769a3b702@gmail.com>
References: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
To: jbrunet+clk@baylibre.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
 bmasney+clk@redhat.com, robh@kernel.org, peter.griffin@linaro.org, 
 krzk@kernel.org, cw00.choi@samsung.com, conor+dt@kernel.org
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, alim.akhtar@samsung.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813290; l=1127;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=2FtXNQG/gbPCcC+mctetdJWB+irNQ9dpmYYxFp7oyow=;
 b=laq0PC5ZdNjkgOR/P6g3OHpnrb8dVMmjXqjaNLQvkwtW4pWuVCDYw9lmWM1q4NH0JxI9OttLS
 TzIT2njMtN0B2WOEOPOIfTkNkIMevJEl7I8sfZ69VrRZgJPN5/F6ObL
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Append identifiers for the PERIS MCT gate, the AUD UART bus and serial
clocks and the audio SRAM controller. LPASS needs the SRAM clock
alongside the existing audio DMA clock for reset. Keep all previously
published IDs unchanged.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 include/dt-bindings/clock/exynos7-clk.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
index fce33c7..630c32c 100644
--- a/include/dt-bindings/clock/exynos7-clk.h
+++ b/include/dt-bindings/clock/exynos7-clk.h
@@ -125,6 +125,8 @@
 #define PCLK_WDT			3
 #define PCLK_TMU			4
 #define SCLK_TMU			5
+#define PCLK_MCT			6
+/* Legacy count retained for source compatibility. */
 #define PERIS_NR_CLK			6
 
 /* FSYS0 */
@@ -200,5 +202,9 @@
 #define PCLK_I2S			3
 #define PCLK_PCM			4
 #define ACLK_ADMA			5
+#define PCLK_UART			6
+#define SCLK_UART			7
+#define ACLK_SRAMC			8
+/* Legacy count retained for source compatibility. */
 #define AUD_NR_CLK			6
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS7_H */

-- 
2.56.1


