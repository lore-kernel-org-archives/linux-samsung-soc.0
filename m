Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757519;
	b=sK2XKZKDWrB/PlXWLTouMPE3V30W49k55r7HPMMfZ4uMIIyOdXH2sfsMGS07D/XdKSIr
	 w7PFm7lmMEPX4e+7RJvz/PfZMOnOYKynm1wbpps2F8bmSSp1rcPjq3NR/tBEa9ZTAB14u
	 TwbEZmWed9IOBxEFyps1YEd3hpqzYvJtOQCbTi2pqipxvKZVdX61DqG44Xi7LdtxFxZnh
	 cQgC9W3fKmkDclSCBdU99GuSIVfPd3czBgBkFweU/K5nCWgNu6jJJPWRun8Mt3L2BBfiw
	 pOZKhUSMvJFtUGwhJVDZaWA97XU9cL4ZJIEQITZGacFTTFoMnFwQGY/R8ApQ2r8avLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757519;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lfv/FAtasX6rawf4u9NIPc7Gsc4RlesKzLRN7RZMcoU=;
	b=gFsXWT3pBiU/9VVzN/eG3LEmg26jLzIDIwg8xuhlB2Rd+jqfvZlOmqV5nYrtvHPGKeyw
	 pKRuZXf8P0cV+y5bFpbDidDIv5wZG18YSxIGzRr1MqJ+MXJ2d5SNYARQMw+4M5LBMDfYS
	 pJ2uiZhmUm8afo3/wVCXvA7fsaATpoMZ/4lmGKLx+VuxYUquUzX6/rj879VeIjqIX7y4Y
	 beilWDtosBQyRCUqVgLWdhL5e5WcgwGyQXvXzS9MHf7GVrHjd2HuZ6WGa06LzZu8akBSA
	 tsEJaZ2RsmrfcFBK1C1GqhzIg8RPkYBRVCE9j9Idw/+RhDPy0fWq1R9POnUBjdLGJIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3otpzrv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760E7606A683;
	Sun, 20 Dec 2026 09:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3otpzrv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757519;
	b=aKrUuJoYsZ7vhGiLgBpBrMWGzhwF2PmIhGmsUYUV+FRrYwjgR7ftr/XJdpJbDZ4/8nag
	 ER23l+IwTVMSsIB6QlGzZaVkIcGTsz7STk+HfomIT2sEqLcYstIWqH/HCoM0QpZMwFSMx
	 V7Wh+6sQYlhzUFQNcPNvyCj2JTD4bWNNGIasuioDAvtrKNdfNeqXNl8EL7Roc6CdTA2O4
	 hnTe8QplwzttS3omMf4AyTHvG0QriyknnLnp2PN5ZahngnhgEZpfQD71HspCRnCBCHWZ1
	 WKgjePbdYFy47zbk8EMMK27J1XzQWVGRO3a45ztzuujMkO+LPe2uNbYNbueE4OvwvSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757519;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lfv/FAtasX6rawf4u9NIPc7Gsc4RlesKzLRN7RZMcoU=;
	b=LGhqj8xU2PP8hU84gSYN7VSuGhiPcMMHMn9SQlrLRQJv14NaY7xVQmMXcv/8qkyXz5rQ
	 zkgpmnk6T51S2vCuetWEQAMbbg1M63wuX+BZkLD6EdM4UHjLkgQLwxUZStBTnb9G2OMpM
	 l5fVJpF7Z2su32QTVxM+c2A3ci019ymdzsAxzGbrN1syOQByj/kD/6uuHsbaoWrmXQkis
	 loN0k7TP/q/Jl+HXCmtG6eJgKs5EXYCeBnjO+NowoAcUpQ8gwSF/oPofiYLdohQhv1LnJ
	 wVA02fUxxHeeco+7V13gIO+ZWENOYXjDhpV6vF/Ratj3J7JnKlVvRcIXWFsLZ6/5Kjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C477B1F000E7;
	Sun, 20 Dec 2026 09:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757519;
	bh=Lfv/FAtasX6rawf4u9NIPc7Gsc4RlesKzLRN7RZMcoU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f3otpzrv+frJdsbntNCgmV9sby1uXsNwJSo/dkOIKcNInL7/ECFQfFGvRiBjYJDkk
	 vOhbCDVWFPLvR2hYWE67wfVjN+rRJs0PJQWPJBpyANGsE30IONBhiGOvZl/6idVJEA
	 RTQ2eO8/pF2gevUA1zVfOBlk89T40N7WcSYLDV0tQOqxNyHBkg/3h/o3llGqIMuWYR
	 MA5nUHHTT+Cvftj5SQ/I5zoAX7iHefj89jWiRppZ+OdZrF45ZbEbJsriCv/OlhUwhH
	 RzcjYqLxAjXeAdtoNSL/02vboJycLzOh4Mazev54XItmPW+A+GkgaubLy8jx+MoABy
	 JuEF7rXgbUhJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4DD0B55BFB;
	Sun, 20 Dec 2026 09:05:18 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:19 +0000
Subject: [PATCH 3/3] clk: samsung: exynos7: Expose MCT, AUD UART and SRAM
 clocks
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
Message-Id: <20261220-clk-exynos7-peric-mct-aud-v1-3-a3b2fd8d6c1c@gmail.com>
References: <20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com>
In-Reply-To: <20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com>
To: krzk@kernel.org, bmasney+clk@redhat.com, sboyd@kernel.org, 
 jbrunet+clk@baylibre.com, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
 robh@kernel.org, peter.griffin@linaro.org, conor+dt@kernel.org
Cc: devicetree@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757516; l=2251;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=ZAxtLMdYZ82QAdhS44aIs1WPWtfjgTe2BONVH+eKUbQ=;
 b=UdpUmecgWqBalijsC9q+4DQZ/yGlNQs63IhEM9wUscuYrwokaNHwIgu3xx1bqCyBJ8rnYEptU
 v8TNwVvOXzKDRu48vHZXQ/28FEmIAHBWz0JS9ok/neVCm1Y4oxKxdFX
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Export the existing AUD UART gates and add the audio SRAM gate next to
the DMA controller on the AUD bus. The two bus clocks supply the
Exynos7420 LPASS reset sequence.

Register the MCT APB clock at PERIS bit 5. Older device trees use the
architected timer without requesting an MCT clock, so leave the firmware
gate state alone during unused clock cleanup.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index 527dc8e..b2deae2 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -1281,7 +1281,8 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 			ENABLE_SCLK_AUD, 27, CLK_SET_RATE_PARENT, 0),
 	GATE(SCLK_I2S, "sclk_i2s", "dout_sclk_i2s",
 			ENABLE_SCLK_AUD, 28, CLK_SET_RATE_PARENT, 0),
-	GATE(0, "sclk_uart", "dout_sclk_uart", ENABLE_SCLK_AUD, 29, 0, 0),
+	GATE(SCLK_UART, "sclk_uart", "dout_sclk_uart",
+	     ENABLE_SCLK_AUD, 29, 0, 0),
 	GATE(0, "sclk_slimbus", "dout_sclk_slimbus",
 			ENABLE_SCLK_AUD, 30, 0, 0),
 
@@ -1290,7 +1291,8 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 	GATE(0, "pclk_wdt1", "dout_aclk_aud", ENABLE_PCLK_AUD, 22, 0, 0),
 	GATE(0, "pclk_wdt0", "dout_aclk_aud", ENABLE_PCLK_AUD, 23, 0, 0),
 	GATE(0, "pclk_slimbus", "dout_aclk_aud", ENABLE_PCLK_AUD, 24, 0, 0),
-	GATE(0, "pclk_uart", "dout_aclk_aud", ENABLE_PCLK_AUD, 25, 0, 0),
+	GATE(PCLK_UART, "pclk_uart", "dout_aclk_aud",
+	     ENABLE_PCLK_AUD, 25, 0, 0),
 	GATE(PCLK_PCM, "pclk_pcm", "dout_aclk_aud",
 			ENABLE_PCLK_AUD, 26, CLK_SET_RATE_PARENT, 0),
 	GATE(PCLK_I2S, "pclk_i2s", "dout_aclk_aud",
@@ -1301,6 +1303,7 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 	GATE(0, "aclk_smmu_aud", "dout_aclk_aud", ENABLE_ACLK_AUD, 27, 0, 0),
 	GATE(0, "aclk_acel_lh_async_si_top", "dout_aclk_aud",
 			 ENABLE_ACLK_AUD, 28, 0, 0),
+	GATE(ACLK_SRAMC, "aclk_sramc", "dout_aclk_aud", ENABLE_ACLK_AUD, 30, 0, 0),
 	GATE(ACLK_ADMA, "aclk_dmac", "dout_aclk_aud", ENABLE_ACLK_AUD, 31, 0, 0),
 };
 

-- 
2.56.1


