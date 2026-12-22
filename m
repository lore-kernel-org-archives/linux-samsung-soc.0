Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970132;
	b=IErFdgMqEyXHcCmvxheeXmTtmpM1P+5w+4W86098Nqo2JWfqZOd5Y9equkYHO530fFOz
	 F1lY8S01oum5l3kBN0ECsPLk/07wdq7BD9tEoaWrg3AjvoxDUxgkrRuiBW72BTlMGXtbn
	 AmQ1xn8ap0U+BAEHhoN14h5JHNSL5xJwUy+hafBVLGC9p0X2kt8uH1rIM8au/yCWFRUpE
	 f3QEWovIVbvSfjustfxQFtRX4A1o9Xxv1hadyCond0B9NNhhyG+RAWb5IiRl/4az4KBW3
	 ptsP/6FTky571/zm7Dp11KwyfBmYjQJaaKGNtLCXpxLDkoLiP4yS7jFYUalxFeEZCqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bWR6P/tP0w4+d9tr+jZY6nV3cX3jdXwSTXKHAzYV4ic=;
	b=PhaVurLHgw/1aGe3VcqdEruF5BRaq8nteIfrgJLVi6EtB8GSV7cSCYeru1UzDgB4loBp
	 ehNZnhI0qnE1yK1isaMTtexbGK0B4k8aBNUwXUtlhPzOtqQKClFAVVc/bOvp2TJUkmcKH
	 VOpM35X9REU6nIjC1Kw5glNrbC9dKrauyCLcwr/QotlJy7cDUhqwckRUebCtlVTIyXSKi
	 x4klkU82B5VOrwBUaVecmMessFtEFcm4p+LUx4Nmp/Wg6T0guCaW13WVzA55XQAoM/mi6
	 uNaAjNe/QsX8XZElNd/VaC9hB+GGO+gnpUPn+jgmfWXISo0/2EPumtkSs1ApCRsH5Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="w5/w1vZb";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098D6606A336
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 20:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 098D6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w5/w1vZb
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c56bf0629c1so250866466b.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 12:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970130; x=1798574930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bWR6P/tP0w4+d9tr+jZY6nV3cX3jdXwSTXKHAzYV4ic=;
        b=w5/w1vZbd3nMlfrkBUm7hh3Lew3m2LBlBezRX9N9iIzXeGcaIB7PnviPr+xErzNE80
         SJK8F13+Qh3oY7yo4QbJ5rk/iiol+xq1Dtu9u3uLlZlKFd1Ns3HCJBzgCHAFwjSS9yxU
         SjHFW/j0UVzFuni3G5R/4Cnj8Tbqni0daXxC6dz7MGj5RnpRh2TIGfPEow4BcSQM694Q
         /8L82OjMBZLtGcEcBJYWBCINzNv6w3f8r0lEdKotTnVdBt4Weav9Fw+HaBmnGOsJLhij
         iAP+5M6A0fZmYcJ/KMFdD2D4bCkw2+uiIV4CFcaW791WcTznazjHXRtXblA2qp+BHR2h
         +ayQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970130; x=1798574930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bWR6P/tP0w4+d9tr+jZY6nV3cX3jdXwSTXKHAzYV4ic=;
        b=Ss4Mw6aYs59erSyAYY/FenuJtF2KIzykZlbsLgciosDoSWtsrywok6qtK2eiIIHTul
         etZshOG1THqd5zocG691VzBOjScFpR+BiySDRsp0BOHJL55kQAnoEGpzoBf60LP5p6Vd
         FdAlIdeeOY9HZZjwW8ccY279GVFMKI0LGgxu5AcBfPgTzWtWnWgsFl6LB2fz2DkKbgw4
         MLcmlSPJA64dknNsQjwB6s9khztW+vTqOkeytngmvV0Fa7mO2rz30KXLujfPJBXW+TAn
         Kh3UaO/D1Vs5NDGx2EZZ1OeAxw+8k1VqXI6UT4Z9v9tNMp2O1ytRITElKBdzL1bQEqQ9
         nvRQ==
X-Forwarded-Encrypted: i=1; AL+hErHt1X2jkV6nlDZhYs2s3eiKDt/t4igeT1NcqKppSEpwKXXkFYdkTYzCCeqZ0LK9ySQobFB+0vansJAnYoUKI4nuxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF92gwvRASfsUH5e5mpuSkS53Cr/3bOG60Jt8j3S4y3WK9ypqLn
	gZZGr6nztB5bH6BpO1n0f8tRyPKKTJDEeuC1fe4fpgk0ZNM6YuJiAlpm1tfm1E9uWic=
X-Gm-Gg: AZFdTZdxq1GZsWlHRRo1PqeAtBBD2AvksYecCz7Gx1eigwrAqXrZwBU6uHQyUzlZArr
	3rZz4Cuv51fUoUgCaN+FOQLhqau2KOy/REiM97I5GaMM1CzWqm/OPhyCyaXlMIeT8nBfKSPocX+
	3jYSvzP/AVr/305DBgpL90jzSngYn84CsAHxONtF9G2Vg6ySi55vIjcNm1Y9AUqKxSMxCBNY8zu
	1mf3gsGSEwnrlsJ35FuTX1GbptmpXPmzuv9IhluGZY+nAmrfB5LrvMfSWJfX8FjCvinS9pD+Qa9
	muA82egvsvJhslGcokxSs0g8wXDbegaIXA2/NZRgzaodpqBp3SKEYHFZmDXOYN2zD9ekH7gL/AJ
	czwL7reJjLPK2LzIZiUcXxKfyrS4k6CgT78oFPMqWpBY1q8B71EkXBRa/cTbXjTA7f721Yo4Pio
	ULQTTdUPrfqMu9C4c6EpaJHFkXMhwDZrpS8+pMKmD3kzUdFVLFC4hI+7yHXW9bTfoaX9e3PV+eW
	jFNKVZzGIcqSpVilryMovFFijieT/Uwz7rmQU/hBDtF92CuiN30qfih3rbBX+ia24CuXYpatDa2
	Tq3HQDDMnSzXQqU9xpmKzRuEqERd2rK1u2KxY1UqDEauJ1zmJ/vR6mC3GEMmRJ2uO0wW1ovnwGA
	ZOJk/xCzUKJnkXgoOLkGuiqaX+dzgTTUeZFjVazs=
X-Received: by 2002:a17:906:a49d:b0:c59:e7dd:ab08 with SMTP id a640c23a62f3a-c59e7ddabc3mr234052466b.3.1797970130398;
        Tue, 22 Dec 2026 12:08:50 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:49 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:44 +0000
Subject: [PATCH 2/4] phy: phy-google-usb: fix UAF on probe failure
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-lga-usbphy-rpm-v1-2-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
In-Reply-To: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

A failed google_usb_phy_probe() can leave concurrently probing PHY
consumers holding handles to freed gphy and gphy->insts memory, leading
to a use-after-free.

This is because google_usb_phy_probe() publishes the OF PHY provider
via devm_of_phy_provider_register() before calling
typec_switch_register(), which can fail. Without fw_devlink
serialization (e.g. fw_devlink=off or fw_devlink=permissive), a
consumer can acquire a struct phy handle in that window, and neither
of_phy_provider_unregister() nor phy_destroy() waits for existing
consumers to release their handles during devres rollback.

Register the Type-C orientation switch with a devm release action before
devm_of_phy_provider_register(), allowing google_usb_phy_remove() and
the sw pointer in struct google_usb_phy to be removed.

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/phy-google-usb.c | 39 ++++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index b820b1e34ad9..102382a9bd13 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -165,7 +165,6 @@ struct google_usb_phy {
 	 * concurrent access to phy_state.
 	 */
 	struct mutex phy_mutex;
-	struct typec_switch_dev *sw;
 	enum typec_orientation orientation;
 	enum combo_phy_state phy_state;
 };
@@ -535,11 +534,17 @@ static int google_usb_phy_parse_resets(struct google_usb_phy *gphy)
 	return 0;
 }
 
+static void google_usb_phy_typec_switch_unregister(void *data)
+{
+	typec_switch_unregister(data);
+}
+
 static int google_usb_phy_probe(struct platform_device *pdev)
 {
 	struct typec_switch_desc sw_desc = { };
 	struct phy_provider *phy_provider;
 	struct device *dev = &pdev->dev;
+	struct typec_switch_dev *sw;
 	struct google_usb_phy *gphy;
 	u32 args[1];
 	int ret;
@@ -606,6 +611,20 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	sw_desc.fwnode = dev_fwnode(dev);
+	sw_desc.drvdata = gphy;
+	sw_desc.name = fwnode_get_name(dev_fwnode(dev));
+	sw_desc.set = google_usb_set_orientation;
+
+	sw = typec_switch_register(dev, &sw_desc);
+	if (IS_ERR(sw))
+		return dev_err_probe(dev, PTR_ERR(sw),
+				     "failed to register typec switch\n");
+
+	ret = devm_add_action_or_reset(dev, google_usb_phy_typec_switch_unregister, sw);
+	if (ret)
+		return ret;
+
 	phy_provider = devm_of_phy_provider_register(dev, google_usb_phy_xlate);
 	if (IS_ERR(phy_provider))
 		return dev_err_probe(dev, PTR_ERR(phy_provider),
@@ -615,26 +634,9 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	sw_desc.fwnode = dev_fwnode(dev);
-	sw_desc.drvdata = gphy;
-	sw_desc.name = fwnode_get_name(dev_fwnode(dev));
-	sw_desc.set = google_usb_set_orientation;
-
-	gphy->sw = typec_switch_register(dev, &sw_desc);
-	if (IS_ERR(gphy->sw))
-		return dev_err_probe(dev, PTR_ERR(gphy->sw),
-				     "failed to register typec switch\n");
-
 	return 0;
 }
 
-static void google_usb_phy_remove(struct platform_device *pdev)
-{
-	struct google_usb_phy *gphy = dev_get_drvdata(&pdev->dev);
-
-	typec_switch_unregister(gphy->sw);
-}
-
 static const struct of_device_id google_usb_phy_of_match[] = {
 	{
 		.compatible = "google,lga-usb-phy",
@@ -645,7 +647,6 @@ MODULE_DEVICE_TABLE(of, google_usb_phy_of_match);
 
 static struct platform_driver google_usb_phy = {
 	.probe	= google_usb_phy_probe,
-	.remove = google_usb_phy_remove,
 	.driver = {
 		.name		= "google-usb-phy",
 		.of_match_table	= google_usb_phy_of_match,

-- 
2.98.0.rc2.307.g244b56dba8-goog

