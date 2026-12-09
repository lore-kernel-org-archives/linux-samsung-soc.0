Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815797;
	b=NoJWcjk6h58iJsJVI6ZDGMbY08rI3d4rQi2vR/TX9V3vdG/JBheekP5phOvFI5rWO0ZY
	 /h344589IxZBu6CVezwZPR7Wk06nnn7sMEWlk6PA0AwatNi56nljS3uqTZQjuac94mvDj
	 NXfL39GFeKpCiNxmIoxn/zk7HCop49Dsg1yXX6lfX27H833HjeCr55c1ZYL1LTTSvnsOD
	 BF9rZg2DS+iscJNAMRc8kwy9v1/7gRlE5dWA+XRApQ6jm+SxC/DTW/iQm1VGnU4UctQLX
	 e/RXCV1qdkI1PaQNYpczTFfIN/FXfArTXZtifeRkOwzAnsgDQPNrYiNzp1jmPCVy36w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=D9wprjg2kB9szjh5pdQzZaf6R3187kwaf4Cdt/dfJP4=;
	b=pxjed3qDHw+XOe21BwCh5xttcafCqYLzL2SVq2RMQ4f9GaL6n0i/4MPPM7iyqVoKU06q
	 e0xIkAxH+6XNPjmB+xTqF3ckM8Y5bRfPCu4uv+awsmVC0IRqKSSDMnwn06VxG1l/r4J8Q
	 K/ExSUqEwzjh9iJjZ3lRFAI2u2RY9OolqnMcqjwnTPjMcDb9TXQeHxFqSv8OUBHeRhkc7
	 w9q+7eUtKDnJzegTw7z00bD3KY1YoX6P7GmuBo6Da9bvrGkDlE4PKo4mfJ+1bHSDmbAQs
	 i7IVVSR4LvaMbNtHy8vyDlw1xfHliNcxL0NRzhEYN+ta//7NDVJ4J8FFvBzJCW7nfrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rxmD5veH;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85AE606A31D
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 11:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E85AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rxmD5veH
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so1276304a12.2
        for <linux-samsung-soc@vger.kernel.org>; Wed, 09 Dec 2026 03:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815795; x=1797420595; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D9wprjg2kB9szjh5pdQzZaf6R3187kwaf4Cdt/dfJP4=;
        b=rxmD5veHKX/3TYTqm7kTQJgCeRlb80Mma75d11zOJ1EkL7G4ccSwaSPuq7MLFPhFze
         PN/aUpApnRZSxsfgR0Std2u7nXdg0+snajut+BGvfxG2o5fS8vgTVmZylsQpHfM8Sdct
         xQYYEpQYMOxDMi+jtSvlLRjE7gzuBI0gaHO/uuje4bWVo296y5uu0gyGv5TT/OdcsUyy
         VTE23XkZ5yuKbQ9ZIpGeur/BSOsOKpkuMZPVa3u90AAcCpxUU7akkz09xWpJW/zJD+he
         TN7GXihXyHFbd2c+Xs6cDcHa30Mb2OPyepYMgxPlIySOGh6sR0yegFeMJ9EoGS8AL13J
         370w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815795; x=1797420595;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=D9wprjg2kB9szjh5pdQzZaf6R3187kwaf4Cdt/dfJP4=;
        b=y2fezxaF9yUN7lVU3jCUVpSLgzxn3vO4q4SEv33KFdVkOve2YX1HBbi9L5OUIF9QQR
         ImZdsfWGwwsoN05aqUU0wRq+l9soto2ZjIPixaEbUjXtGSSJJWypVMZTFjA6FJVW/RRo
         JFsgyTX5rzgWHn1uWlLj5E93OEFelYq5SLspxtu8Ku1PnqD5giN8ZE6oEMuZwTdNCoI2
         EYHFhywrxYWhW7G13UxcvBYfoE8JJAAaUcOB1tlZoD5do7+PobtYQnvlx98XQYZFXLvG
         MPCWOaK0c7i3Uw3xtjeHK71KfDoPwdpBAj7vSf49CnUnhSrbLHQ/TKr+Ov0IVbR8N7eJ
         BOcA==
X-Forwarded-Encrypted: i=1; AL+hErEbe6+mipX7kVGNqb3D61bwuov+Rh7kA67D5O+77ZADvij9P5OyfRlBhLiED4CNPzEd16unWWHFkY75JDbhB7iPNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHV3HwhRan9k0OYCYOZXEm8CJ5ZNyX+AbwmO/ysP6bmtJvF1FAY
	mxnd3iAoc6ckvB8b4vNUkceTlpdA07zNhA6pYE6YJ4sH4op4bLRcHIolu/jdjSzj08Q=
X-Gm-Gg: AZFdTZdE/Dyl0hbR30F0mtUwJ0jBhe1ga0DRBLkx3W+XYTR1+iDEEYR8krNiOkdx1fb
	FM/USO/rn+3m9KC1HXsJ5fB6yDVhFx3+wQxoc8ZEwdqnhyvSBnZM0JrvZ7PuAY5JVrdTVNC3pvc
	/hRaVVKQa8KPzra5Pka3Vnjks9xEGe8ctEc42BH8RANxypfkraFfLhPPg06U6/olUZ3eVwuFA/o
	dqpRHi34yKAkzvLVDs5iPog3Ot+8SqcFmszHJeAGlMOqkRQND44gDZ2AfJmApORmHlc+LlAqn7a
	+Av5mFCUX4B7IU3JALgXF0yiVJIOsOkcEMVP6H6g2XOwp0/sN7aq8qxkAV6HFs/2SVpdec6EC+e
	QURE2k4aFI+J3lIHifdbGMlkIvp9gQArEcIQn+pbPap6LdZKPAbyu+zS6Y5OnUCVAonmjNjXCT6
	fppO4YS8uuoCVjgzxcKNNZadzqu50Ien60vy7hjhTBIaLMRuPPJ6Z8PASK2mWSUtQIAD+fl7IsN
	FoXb2cEAKB3uEngDZIYLMZ8hTP97VMBGR1GucBUjUJirPlrUwJKUk8+/FYuW8nObHQ1gfXtm1c7
	FTYLeigjWppZ7EC0KDlaLnXwrJLRv5h+o68MFIXRO5lRzdgdbnKFCvdNhVV6+9Yi1pYIi25Ouwd
	kHNX8v5hE81c5CO9ysA==
X-Received: by 2002:a05:6402:2803:b0:6bd:7b92:bf31 with SMTP id 4fb4d7f45d1cf-6be65f605bcmr1323648a12.38.1796815795321;
        Wed, 09 Dec 2026 03:29:55 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66671583sm600632a12.32.2026.12.09.03.29.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:55 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:29:53 +0000
Subject: [PATCH v2] phy: phy-google-usb: reset USB3 PHY before init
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
Message-Id: <20261209-lga-usbphy-init-v2-1-295f8b9ca13e@linaro.org>
X-B4-Tracking: v=1; b=H4sIALA7GWsC/3WNwQqDMBBEf0X23BQ3lVB76n+Ih1g3yYIkkthQk
 fx7U+9lTm9g3hyQKDIleDQHRMqcOPgK8tLAy2lvSfBcGWQrFSL2YrFavNO0ul2w501oJbv7TZE
 xUkFdrZEMf07jMFZ2nLYQ9/Mg46/978ooambqqCU1YY/Phb2O4RqihbGU8gX9FVYArwAAAA==
X-Change-ID: 20261119-lga-usbphy-init-a624836eff26
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

google_usb3_phy_init() assumes that the PHY is in reset and that the
Type-C Assist (TCA) block is in its power-on state. Neither is the
case when the driver probes for the first time on Pixel 10, where the
boot loader has used USB before: the PHY is out of reset and
operational (lane0 phystatus is low right away, whereas it takes about
12ms for a PHY that really was in reset), and the TCA has been
switched to USB already (TCA_TCPC reads 0x1).

When the PHY is initialised in that state, the soft reset of the DWC3
controller hangs in about one out of four boots on blazer (Pixel 10
Pro, 12 of 50 boots), with DCTL.CSFTRST still set seconds later:

    dwc3-google c400000.usb: DWC3 controller soft reset failed.
    dwc3-google c400000.usb: error -ETIMEDOUT: failed to initialize core

In addition, google_usb3_phy_power_on() waits for the TCA to report
that the transition to 'no connection' has completed. The TCA starts
that transition by itself after a power-on reset (TCA_TCPC resets to a
request for it). Without a power-on reset there is no such transition,
and the wait only succeeds as long as the event is still pending from
earlier. Just asserting the PHY resets before initialising the PHY is
therefore not enough: the event was gone in 8 of 32 boots then, and
powering on the PHY failed with "PoR->NC transition timeout".

So, before initialising the PHY:
* assert its resets and drop the reference clock request, which is the
  state google_usb3_phy_exit() leaves the PHY in
* clear the TCA's events and request the transition to 'no
  connection', so that google_usb3_phy_power_on() waits for a
  transition that this initialisation has caused

The resets are kept asserted for 1ms. That is the duration that has
been tested, not a documented requirement.

With this, USB came up in 20 of 20 boots on blazer, and in 25 of 25
re-probes of the controller (unbind and bind of dwc3-google).

Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: RD Babiera <rdbabiera@google.com>
Tested-by: RD Babiera <rdbabiera@google.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- rebase onto next-20261208
- collect tags
- Link to v1: https://lore.kernel.org/r/20261119-lga-usbphy-init-v1-1-1de4e0e6b191@linaro.org
---
For now, I've not added stable@ as the phy driver only exists since
7.4-rc1. If this patch isn't applied before 7.4 comes out, it'll need
the tag.
---
 drivers/phy/phy-google-usb.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 2acdb2b0e534..4d70b2f1cfe3 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -8,6 +8,7 @@
 #include <linux/bitfield.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
@@ -366,6 +367,25 @@ static int google_usb3_phy_init(struct phy *_phy)
 		return 0;
 	}
 
+	/*
+	 * The PHY might be running already, e.g. because the boot loader has
+	 * used USB. Start from the state google_usb3_phy_exit() leaves it in.
+	 */
+	ret = reset_control_bulk_assert(inst->num_rsts, inst->rsts);
+	if (ret)
+		return ret;
+	set_pmgt_ref_clk_req_n(gphy, false);
+	usleep_range(1000, 2000);
+
+	/*
+	 * Request the transition to 'no connection' the TCA does by itself
+	 * after a power-on reset, and clear the events of what happened
+	 * before: google_usb3_phy_power_on() waits for it to complete.
+	 */
+	reg = readl(gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
+	writel(reg, gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
+	writel(TCA_TCPC_VALID, gphy->usb3_tca_base + TCA_TCPC_OFFSET);
+
 	reg = readl(gphy->usb3_tca_base + TCA_CTRLSYNCMODE_CFG1_OFFSET);
 	reg &= ~TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL;
 	reg |= FIELD_PREP(TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL,

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261119-lga-usbphy-init-a624836eff26

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

