Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728752;
	b=pI57lrhAD69PgQcdE6HywWUWD779jsbyRXxXdZLMRQ53MYkBsQAb8C9BlQ6wNCR/CooE
	 qFihREpaY+Hud+H9+hCdStakB0WHLmSLK+yOpm2gu4Q5NYAreTkBhg/6Uci79EAAwzMuX
	 KcpluEk3So+wRCVx+eF65OkwzlKbE4rxyynbhp7ul7828EUIqdMisW10wrRwLqQ7oquRM
	 /z7y4EriY3dIyoas8GoTzvuXvHRP0a7Ken9z4fqAw5VKo48vc4VX7+ZOFdz5am16oK4n5
	 OszVWNaZLkDaGx0JQas+2PBuqJG0DZhdVQNhyC1LGbbqGj6LIn0HlrLMKMBR6Jjq5mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728752;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2G601btQsXPBkq3PRy2MfLVfqN46vF268GFfP+/v1ag=;
	b=zRTWfNqBQ8TUU/8pOUKtdIYRpwHvFSI11Nhuv4ui6K1qDRyJsKRDbvPAbUi2vNTd+aCt
	 pB3HVc+DGdx5tCtwKa1TtW5kRkG5owPpDjfWTQVKkhuFSaeTlPsMCMKx8CBfwLdIZuhl9
	 IYisgywXlaleEHxxaOS67ben4Hf7LBNZHVPS5OIdV86G3mZTvNmuI3zvHxN29AsfiKbcf
	 z35wBfZsOdzOkH4q+i2KeihIVdbp4Ps33sjx67q7/iBR0cj9OJeZpPTTjaLkthcPBEtMf
	 NTu1UHWi1JkgN/8cugPxf5tfQNHW2piWu2QMKDvebhkLOLyKF7ArcGp1gyhfUMtXQzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7FCRObq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536D0606A68E;
	Thu, 31 Dec 2026 14:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7FCRObq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728751;
	b=lu82KOTX0N/7ThDO5lhE+JEbiyU6a3h/guccoBkMe9L3CFSCn7+0v6D0i4QRs95Ky2MK
	 axDKSKufiqHxNKyWlTQKLGFP/rAeE8dHrrKhUYyTNd0nykB6VlAqFe4QRqIcr7/KcSEy2
	 f1Fqd4CL1/WFqLtg713NSASNyEoYRVHrtD7C5hRN/BOcNaOk9xs+H7tMtJpTnFqTy8SY2
	 2SExw3sN5bsu2bIFj7GKLEOdIuHEuutqSmrOgmVPUS/wXJ3TJ5Als4zxknh87U+KFl1GQ
	 Wx3BnjvGb5H9oUT5SQEF/XC172yqLphKgkLzzZ7GEbGswP7RwxNKw8BgRsChjuHPOEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728751;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2G601btQsXPBkq3PRy2MfLVfqN46vF268GFfP+/v1ag=;
	b=qEGrdH40+e8FWvCXy4QjhfHDFeFMfUAMx/TDpWOoJKJGcmF9ITeMe58hiMw2MVlnff8p
	 KpTDcS9dHP5e0llYLYOTynl9q6sFh/b9XSXBL3trZpsd3WY2Y0hupUegLJTOXjwokp8YM
	 42uNKWRkJ3p4mHa+vunGWwiDuTXXnbYeKP+DIVC6X0KUwqAQV1wF4LDbxeAInlN0XW6sF
	 ptt/ad4bU/XQow6QdiVHEsHh38QSUdTI63uIwJ9mCcdxoKWvPN7xOeVi+k1xAR6fKvx8G
	 WlT9vrmu32sJyl1aWRbgAABdSH3BHwMeKrMg/qfoUY9GobSuG9mp+0qzNdAfPxYZMRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65DDD1F000DD;
	Thu, 31 Dec 2026 14:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728751;
	bh=2G601btQsXPBkq3PRy2MfLVfqN46vF268GFfP+/v1ag=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C7FCRObqRunB4HVe6qbQhULZ7FQHmqy2w6WDOtzPs7/Ezv211df4Ijt0LyvLOWLhi
	 5ZtqVdx+tNDKsz0QVsoatBbVHCaGj9m/mMCW/PbeD/qa2rJzTW5IG1cV4MR0HNjfIt
	 DQOok+XwFNRnW3TSfvOA8RMUOtdLeizTclXi9uh2QAChVfnOWX6tLgvd3tqZYDmOyK
	 A7ehnieBgwzhiufF+JPTKL3xBfHF4KAkuF5Kyn9DeFioNmqmpOmHKK5uQOJB5f8aJm
	 7lIYUhFzTGtFftW376cOY9ce5KvWYWH0f4eotoRf/bMUk3yRY6Yzs+P1L71NL5/CAh
	 gr7NBaNBA7gMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E690D58EF4;
	Thu, 31 Dec 2026 14:52:30 +0000 (UTC)
From: Soheyb Boulaa via B4 Relay <devnull+commits.soheyb.dev@kernel.org>
Date: Thu, 31 Dec 2026 15:52:26 +0100
Subject: [PATCH v4 1/3] phy: exynos5-usbdrd: power the Exynos2200 phy down
 when its init fails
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
Message-Id: <20261231-phy-exynos2200-init-v4-1-c70b649173f1@soheyb.dev>
References: <20261231-phy-exynos2200-init-v4-0-c70b649173f1@soheyb.dev>
In-Reply-To: <20261231-phy-exynos2200-init-v4-0-c70b649173f1@soheyb.dev>
To: Vinod Koul <vkoul@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Ivaylo Ivanov <ivo.ivanov.ivanov1@gmail.com>, linux-phy@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Soheyb Boulaa <commits@soheyb.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1722; i=commits@soheyb.dev;
 h=from:subject:message-id;
 bh=yGgkf71zllybfI4+l77/8vqLCaZo8MbP283Oi2KJq+Y=;
 b=owGbwMvMwCVm2Sc2W/aqVjjjabUkhmyzHN2qpftzClezH9Y6bF4oeGuWwK1Pd0/NeMW7Ynamb
 VGo6MyWjlIWBjEuBlkxRRbVzkPyy9pYpzSFtMjAzGFlAhnCwMUpABMpNGT4n8R47KzlAvM25vxj
 xRN6Ts+dbbmlw+VwdKPF/x2n/s6wNWT4Z61+uHulm1mRcGmDl7eYk6jp9Z4v52Yk6R0z4S1/Kn+
 fGQA=
X-Developer-Key: i=commits@soheyb.dev; a=openpgp;
 fpr=2589C21FA68605948254841C398E169B1DD52A57
X-Endpoint-Received: by B4 Relay for commits@soheyb.dev/default with
 auth_id=2064
X-Original-From: Soheyb Boulaa <commits@soheyb.dev>
Reply-To: commits@soheyb.dev
Content-Transfer-Encoding: 7bit

From: Soheyb Boulaa <commits@soheyb.dev>

exynos2200_usbdrd_phy_init() enables the regulators of the UTMI phy and
takes the phy out of isolation in the PMU before it enables the clocks.
When clk_bulk_prepare_enable() fails, it returns without undoing
either. The phy core does not count a failed init, so no exit undoes
them later: the phy stays out of isolation, and its supplies stay
enabled, until an init and an exit succeed.

Isolate the phy again and disable the UTMI regulators when the clocks
fail to enable.

Fixes: cc52a697f87e ("phy: exynos5-usbdrd: support Exynos USBDRD 3.2 4nm controller")
Signed-off-by: Soheyb Boulaa <commits@soheyb.dev>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index 2186b745d..647bf3fe1 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -1463,7 +1463,7 @@ static int exynos2200_usbdrd_phy_init(struct phy *phy)
 
 	ret = clk_bulk_prepare_enable(phy_drd->drv_data->n_clks, phy_drd->clks);
 	if (ret)
-		return ret;
+		goto power_down;
 
 	/* Set up the link controller */
 	exynos2200_usbdrd_link_init(phy_drd);
@@ -1477,6 +1477,14 @@ static int exynos2200_usbdrd_phy_init(struct phy *phy)
 	clk_bulk_disable_unprepare(phy_drd->drv_data->n_clks, phy_drd->clks);
 
 	return ret;
+
+power_down:
+	exynos5_usbdrd_phy_isol(inst, true);
+	if (inst->phy_cfg->id == EXYNOS5_DRDPHY_UTMI)
+		regulator_bulk_disable(phy_drd->drv_data->n_regulators,
+				       phy_drd->regulators);
+
+	return ret;
 }
 
 static int exynos2200_usbdrd_phy_exit(struct phy *phy)

-- 
2.56.1


