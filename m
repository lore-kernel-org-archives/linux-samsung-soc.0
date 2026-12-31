Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728752;
	b=kvSCI/Jd0+ay2MlYrK85pMJExP66s7t9o5HoPspnjNrS4o6SmsY7EX+isnEDRj9cMxUi
	 k9ZSKYKGiDRCcXHT/C9H9URxEEvtDEogbooXkcvBwm6vrbiP2/KQLZV4G5ZjtnEKGdGmh
	 M4mWBB3/TZv/BsbzM2638KbTm0JDgZj3P63zEc9pKFP3dDJl7WvozeOxVra9s2yTFOKY5
	 Oi1tqRbHYJ5X8GZpHN1ETx3iPAONMUBjGBc2l7s8OCthGy10Dow1fBe6auQyC6wChHf3t
	 t+8QLUJwPQokU7yWW4nZGxac+IKtCn9h4hV9F/IaqR+wzlfULTCzEN1hKgFwXdMjJXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728752;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=85UxgWozvLoE0Q14Zg84qp0tcJLcq7cgSyv2X0gtIV4=;
	b=NbZYolRsajYtxn6CwU0tBiGHtJfxpe5y1/MgFPMg+N5LCc6ZHme2wzJcemt7cwSTclRl
	 KJoTI/VlLrS7euQQdDkZYA53lcMbNH4mwAYPPH56Iix8wNVdhgcg6RggPvHoGVtO/1MBt
	 mdpDRkab8NIegzWo+McLyBEoW/PjSGKAFOsvTxAPEa4GaDB4mx92YzBCfq8ueM3lpbmUY
	 LRJrUhCwCpKKYDYC+g8e9MAUNUmVUXP329ZO4DYF++CpFv4N8GqnROuN+nRdNhPlAnwuI
	 ptjpfg5EcnRquwnYyNufeXHwGTxaSCqJ6dApZxRhVEE7UMY3ipgnizPneSwqegfPx/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuYj+Zn9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53700606A68F;
	Thu, 31 Dec 2026 14:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuYj+Zn9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728752;
	b=eecixVuaRpvJEmFjnRjoMzaOVkD0skXWIbYp0OMWvnulzsC+OZBlUgYAgvr1O7Hu/gNj
	 fQZJTFzEgm1Eib82KuHMx7892mGe0TXzdJdX3CSEa38+r6hB333IxermCwUnXlmO0tXDM
	 M+WAdcOjrpMhH3LBYT+cSBM4wJgN+BMB3BjSQKwUbKdoKe9Un9lccRWllTqTLftSSSyPx
	 S8y47V4078oMHMD4U0tbrXuQvxFeiG2oj1kdrDiVqz4Bh+/x21+HG6wrs+/McEHYGPPjH
	 f3MjRVCQ1IRb2ppwKZHlonvBBwkv+COpW+a5s/gXeuZjw7AYa0M73jO7GRLssietMag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728752;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=85UxgWozvLoE0Q14Zg84qp0tcJLcq7cgSyv2X0gtIV4=;
	b=U/50gAGJflF5FIuY1y17SxbHhpbu3fOusjMmJFYkVOLmd7tUr9TI9jGtde9i2sWr/M1I
	 cpiL9pXEARMDiXfaDM1pkpLM9m07LApp3zt93BTZzTA1WcOrd2WhntrcAnumoxAUOBs/3
	 0WddVdg2WEQrvi1QeSayMkTcm6LXAKDVKROru2+hNvESUJeU0RaZTpl26KYrCdtrbQYXQ
	 +zZlrQiMkV6gF5HITOn9m8D/Eb6dIIP1QhurNCXB36l/0LBmkPlE4JGcuCPa6EAm4X7Li
	 1+gE4/c0pkuAHEBy8WUwRJBwTKZeeZzHU1/UcCMrlhhR/TRFXARgiAL9cflS2ZnYDkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A57641F000DE;
	Thu, 31 Dec 2026 14:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728752;
	bh=85UxgWozvLoE0Q14Zg84qp0tcJLcq7cgSyv2X0gtIV4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OuYj+Zn9zu8sR8joM29mq4ZgVruGx79B8S4vOw9EV3k85ueYaM6T8dQiq2K3Y29nx
	 GmkhhSu+FvEiOCF7XQjC+UsjRf3xQs0tcIkYYHyG7dtdmn/JwLnIXdP7O0GvWyU3k0
	 l+rdecxh3U083SQGS11I/geuAIx08rs/r4N/hanDfAfxypoXL/AOKLuHTvWRrHifBP
	 LUbErKB5BEfnDK3O0XfN3oxIV35TDb5OdNJ8HNkibytW0mhWLcXWPct+k1qfGLNzVQ
	 rAkcGMkeKEGL7QzKKCgdNbTNB+VTP9YL5WiD+xBXIV+D3cnsyaHe+cbX0h+NalH2vL
	 sf0wj39J7RHdw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 339FB58EF8;
	Thu, 31 Dec 2026 14:52:31 +0000 (UTC)
From: Soheyb Boulaa via B4 Relay <devnull+commits.soheyb.dev@kernel.org>
Date: Thu, 31 Dec 2026 15:52:27 +0100
Subject: [PATCH v4 2/3] phy: exynos5-usbdrd: return the Exynos2200
 high-speed phy init error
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
Message-Id: <20261231-phy-exynos2200-init-v4-2-c70b649173f1@soheyb.dev>
References: <20261231-phy-exynos2200-init-v4-0-c70b649173f1@soheyb.dev>
In-Reply-To: <20261231-phy-exynos2200-init-v4-0-c70b649173f1@soheyb.dev>
To: Vinod Koul <vkoul@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Ivaylo Ivanov <ivo.ivanov.ivanov1@gmail.com>, linux-phy@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Soheyb Boulaa <commits@soheyb.dev>, 
 Sashiko <sashiko-bot@kernel.org>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2093; i=commits@soheyb.dev;
 h=from:subject:message-id;
 bh=evd97yGNhrBLndep+Nhfu2KHblhwavVED9osb5AYeC4=;
 b=owGbwMvMwCVm2Sc2W/aqVjjjabUkhmyzHN1rundFvZl7rZ5NKOhMPMPCZnpsUugB1d4TqgtlT
 Kv980w7SlkYxLgYZMUUWVQ7D8kva2Od0hTSIgMzh5UJZAgDF6cATORCEMN/V7MYB92eG3diN7N+
 m+pw/6vSCeN4j89zPynudn/IcMHnAMMv5t0MN/+uyOD6NDest33WLjnRabLsgWnsciLZQjc5dyp
 zAQA=
X-Developer-Key: i=commits@soheyb.dev; a=openpgp;
 fpr=2589C21FA68605948254841C398E169B1DD52A57
X-Endpoint-Received: by B4 Relay for commits@soheyb.dev/default with
 auth_id=2064
X-Original-From: Soheyb Boulaa <commits@soheyb.dev>
Reply-To: commits@soheyb.dev
Content-Transfer-Encoding: 7bit

From: Soheyb Boulaa <commits@soheyb.dev>

exynos2200_usbdrd_utmi_init() ignores the result of phy_init() on the
high-speed phy and returns 0. When the high-speed phy fails to
initialize, the UTMI phy thus counts as initialized, and the controller
goes on with a high-speed phy that is not set up.

Return the result of phy_init(), so that a failed init of the
high-speed phy fails the init of the UTMI phy, and power the UTMI phy
down in that case, as when the clocks fail to enable. The clocks go off
on both paths, so the result is checked after they are disabled.

The next patch, which exits the high-speed phy with the UTMI phy, relies
on the result: an exit after a failed init would otherwise take the init
count of the high-speed phy below zero.

Fixes: cc52a697f87e ("phy: exynos5-usbdrd: support Exynos USBDRD 3.2 4nm controller")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-phy/sashiko-outbox-205724@kernel.org/
Signed-off-by: Soheyb Boulaa <commits@soheyb.dev>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index 647bf3fe1..2efe21811 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -1370,9 +1370,7 @@ static const struct phy_ops exynos7870_usbdrd_phy_ops = {
 static int exynos2200_usbdrd_utmi_init(struct exynos5_usbdrd_phy *phy_drd)
 {
 	/* Configure non-Samsung IP PHY, responsible for UTMI */
-	phy_init(phy_drd->hs_phy);
-
-	return 0;
+	return phy_init(phy_drd->hs_phy);
 }
 
 static void exynos2200_usbdrd_link_init(struct exynos5_usbdrd_phy *phy_drd)
@@ -1476,7 +1474,10 @@ static int exynos2200_usbdrd_phy_init(struct phy *phy)
 
 	clk_bulk_disable_unprepare(phy_drd->drv_data->n_clks, phy_drd->clks);
 
-	return ret;
+	if (ret)
+		goto power_down;
+
+	return 0;
 
 power_down:
 	exynos5_usbdrd_phy_isol(inst, true);

-- 
2.56.1


