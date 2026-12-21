Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813308;
	b=HaqaNdLfg0f76reqaONlMhDPFLWtDGxvcIwbHoSo88R8VraHuLyz4MqCMcbYfqW6syX/
	 FtIhbWjn6dN6dmgxrLJCZyey2Vnex+vrVfnv9/sAfk3ZVyWoMtZAtdKn7A2hfAmtuWx26
	 4QSefLImzOSJdLmeDa5bpXN/Wszz9363eM5ibwQAGq9p4qX0/91h22xkL7S+aPH4Ir8xe
	 S7EuT02FDJi5iqcDRvDdITpnE7SnL2CvlEHhXZAMiSyJqIFmnOA9ktOPNTSNZhSbHi9zQ
	 EgyxLys9AiNVzPslJGS20Yv4Vrk+YTyMstM2SF2qHzEERUcjVBX0oLOH3QNKaYFi76g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813308;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LDf0xKNAasPZRQ6bflmv1yP3W7gj4fJUe8uYZ86GEK0=;
	b=PMfgAdETWe9zU1b4yU95NWEX7YphZe98McYh+hX3kUzSHGKeYmknhNTo++QvF7BeCyHK
	 gmOUGqJb7wxTg8/MhJYjd/clHTUbDxpkYDhLbiDjLR5H4T965FHitsM73y6F/DAo5hJ2O
	 rJoinUUVIegoJbEQJomBbiH6D9GhsvvXA01GhC0xvcBZrSkJazC3kDSe2b8dmKcgC/V9X
	 fh2nCDsmgwUdpqyUF5e/6xdA93OGuHg11onfFnn0xse5xzbGc6MdrS5IrHPPZoLRkXNua
	 kwNDhuJTuMIaG2TvBntAjri7n3n5oEz/kHS+Aac1bitGlRecw73m2HwFzsgs+gOKuQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOXCLRRk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF12460A5BC2;
	Mon, 21 Dec 2026 00:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOXCLRRk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813308;
	b=EHrIKnkWRscHCvX7cFGg73Hxthh86Kwmu0qwr0hd0L+RLaHrorwsKM52MwTQEocMNTKp
	 JjFsse4QaYbHd51q99rxDXLmbjAY3GT6qGRO1HLNNCOU9wljRi4rbKqy92Zf5OQ+aXWXG
	 OBSC2goyzgYZG82ywmU4powf7dk+Gr3eR9mQ86b46rHurWDLF+sbWOhZVLwxQQVK0FOd4
	 DK2BFsOTZhDtCXVP5ViZEds1iNMt4l8+SEdHXxQvEA3TZgNg+/jlA0cD7pGw4OkKsogJL
	 unZCYicYsqsKUx42NdWhFHVK8ZCA74IImsKdsq9pdxi8uuGgHNAHY7Lzp/97vxOp7bg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813308;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LDf0xKNAasPZRQ6bflmv1yP3W7gj4fJUe8uYZ86GEK0=;
	b=VNjaIbBdCpBf1qgl8naghla0/OU5Jg5vpkCitk+pbd88MTs9yyr6Nio8sH924D7AwmXo
	 R2TrD+5+8PBfxRNzKUktTbvfLDa9kcLLEEATKhWQUgSfTLtgnlfV/dVMX+wyBH+Cc8no9
	 3OY6auEjsbCY1PNuCjyndht+3uGhLLo6+JUPX6LbE89bpTXCxuYBwT8y9HTr9OAWR4pBW
	 eDCVbB49QBVV22mV6e6QLf6c2YKwV4BDQXYJ2bgcIFxyfxIewBmy0s9BqTt98LhCUJsVT
	 5LhJjH5MeONA3Xj2yRMEB9ke2sh1AJzHcD5og3lklrnNujd6+6c7HSRflqCu3lKaP9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A4DC61F01D41;
	Mon, 21 Dec 2026 00:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813308;
	bh=LDf0xKNAasPZRQ6bflmv1yP3W7gj4fJUe8uYZ86GEK0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mOXCLRRkoIJRPPbdb2p76HAQ+ZZUq+CDA13mbbRf81wi9G6TNLd8je/bJ6Z39hG8f
	 orvp1hGbaEQoJnY4Kgq69iV3wJAZbEMJ6mpw59cULV93EZeixbNgtGrmO86wLiKDtC
	 wooHNTedWlvezrJ2tsK1MdYud6LAX0sbcdrigA2bIuHW9sT2E5mXeybS1nOpcuPXAF
	 3eRt4GSArlEXtn+pDl9fOQqYQjWUG0q4pRciSWiqpehY+OGA+9yJSdKLAbbzu7NLjY
	 KpaxEBZlqOU0aBHeTTbZNE/fNO2bKiXXa4FDrnI0H2/JCHs7dgP4AW8u/mo4hCOBXf
	 Jw7+lHOz4apRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A894A55E74;
	Mon, 21 Dec 2026 00:35:06 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:35:06 +0000
Subject: [PATCH v3 1/4] clk: samsung: Undo PLL enable on lock timeout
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
Message-Id: <20261221-clk-exynos7-fsys0-hsic-v3-1-6e9545fa24b4@gmail.com>
References: <20261221-clk-exynos7-fsys0-hsic-v3-0-6e9545fa24b4@gmail.com>
In-Reply-To: <20261221-clk-exynos7-fsys0-hsic-v3-0-6e9545fa24b4@gmail.com>
To: krzk@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 cw00.choi@samsung.com, robh@kernel.org, s.nawrocki@samsung.com, 
 sboyd@kernel.org, conor+dt@kernel.org, peter.griffin@linaro.org
Cc: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813305; l=1584;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=Jiwj11TWIyKah5tDLU11sdzGIGYojrlsLW8DscBYtE0=;
 b=cHpzOlmgz+IMpj0qKYadwF7Yu5dTC1KkqLOu238VKZcUORhxug6kP6JDJafxMTQpzSE/EorEe
 w3WR8HrRUZGAegfejbovnnbQfZqRZFB0o5CqtGp+G0GP1EmFD1DMe3T
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

If the PLL fails to lock, the clock core releases its parent without
calling the failing clock's disable callback. This can leave the PLL
enabled with an enable count of zero.

On timeout clear the enable bit only if this call set it. Read the
current value to preserve unrelated fields and leave a PLL enabled
by firmware alone.

Fixes: 44a9e78f9242 ("clk: samsung: Prevent potential endless loop in the PLL ops")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-pll.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/samsung/clk-pll.c b/drivers/clk/samsung/clk-pll.c
index 3d837bd..286eec1 100644
--- a/drivers/clk/samsung/clk-pll.c
+++ b/drivers/clk/samsung/clk-pll.c
@@ -100,13 +100,20 @@ static int samsung_pll_lock_wait(struct samsung_clk_pll *pll,
 static int samsung_pll3xxx_enable(struct clk_hw *hw)
 {
 	struct samsung_clk_pll *pll = to_clk_pll(hw);
-	u32 tmp;
+	u32 enable = BIT(pll->enable_offs);
+	u32 val;
+	int ret;
 
-	tmp = readl_relaxed(pll->con_reg);
-	tmp |= BIT(pll->enable_offs);
-	writel_relaxed(tmp, pll->con_reg);
+	val = readl_relaxed(pll->con_reg);
+	writel_relaxed(val | enable, pll->con_reg);
 
-	return samsung_pll_lock_wait(pll, BIT(pll->lock_offs));
+	ret = samsung_pll_lock_wait(pll, BIT(pll->lock_offs));
+	if (ret && !(val & enable)) {
+		val = readl_relaxed(pll->con_reg);
+		writel_relaxed(val & ~enable, pll->con_reg);
+	}
+
+	return ret;
 }
 
 static void samsung_pll3xxx_disable(struct clk_hw *hw)

-- 
2.56.1


