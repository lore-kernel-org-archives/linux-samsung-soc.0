Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796208237;
	b=PRKjsJd/GhA8cXLk2i9mW2m5A+RPtJvoWkU9eRIYQ3O53dsbbNcXfGj00/O/PonAMwGJ
	 YPb7TIoWiOQJ3FdZuwilnz3fljmg9kpelZ9xmCBqC48bB9XNa3mnemr7nAWeJdD0yjewZ
	 T1NN7llbVIN0LtzfKT9RJvp4zTVDhGqJy/1aoP9SzBVH+oOq6zvGbvsadOuUdRNSneB6B
	 fwmqB8yxU7ViqJsRzYycsSXBv1aIPbDbS7FOs26wTvnfqwHTstLcUW9JmvKhCQstwUYCz
	 5QhF6mSWv73NSpSqM6a3qs4mw7HvOU/9IH1rxsm5+dxNoP8zJiiTOjE9unAM4EjcT7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bLLuTnimCcZ+4iaZx2JhcONnQmOniI5oqdhClJf1nxU=;
	b=BHDL3websi2Pqv8/zazxNfgK7cZMwN9Fne+MYZp8Ds+AqLZdvCswTsBokK2XPVxXu/gh
	 Mfb85ah0//1Ky2Gx4+KzMTX62QPyJavjKDouzloHl63GZQPpL2SkdtLByEAUMsNmfflV0
	 jY7uOi2BntmhQUqiLfw9F+zjcLffsh4/+Vl7kItJXKpILJUbPtvslDobfhygHvVoSauRl
	 qsfMxUmsFP2y7yolbsCT5EMICAMQ2rrnB9QFjIG1BintUA9uf+gZz9mcXXux3RXpTYRGN
	 tTamwE2kIg/LvUcL+IK1WH/+SmzgFVevop2PVROVtGLdVHQesXEwRX2cWcxePa96I5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V5L+AqA1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C6A606A6B1
	for <linux-samsung-soc@vger.kernel.org>; Wed,  2 Dec 2026 10:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C6A606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V5L+AqA1
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so14913267a12.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 02 Dec 2026 02:43:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796208234; cv=none;
        d=google.com; s=arc-20260327;
        b=FJMc8iEIrismy8h4H2a7MqmKVCGkscZbjbZe0jC3LjJ2zahaq2ggYx1Hy1bGlqI58Y
         /aDeovvaSC6GLYpCpxoC7WM9foDuKRhVHpmIFHoSw5rrm0EyRMhG6nVP+vt75FSe7pAI
         2EH12J9dhyiFdkZoHjdC55alR7jUXBPEkTmY3ffsuVzn505Ll5Y96KYkYGGAS2FKmD6J
         8Uwy1tCaeaSiiuen/Pu1LaUC1YAMAjybPuyjXzZEh1hz/7hyWPSThauwp3v1g7/M8r2W
         BjtVs/AXKUnfaySuRfrO15Bsdh6a/Ji2ahuKKkn9hKxNuomGTVRVTHDvwKuiktEPhzSG
         540Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bLLuTnimCcZ+4iaZx2JhcONnQmOniI5oqdhClJf1nxU=;
        fh=d1yiYBhm4nVnYNeHVjRkQk1RJ03WdNzoKyVwohDIY5Q=;
        b=mClncRSbZFcGoBE6bejSMlZqftsFPZ5/Z6ZYWvdhdtdKSXkK87VUVfryT0MMIqzMiN
         WWpoXO1fJ4MbDUXywsKpFxYNcPkkSm7DfQUcTBlSMUHNakROcWD243kMnjGsIrvEukPX
         SvwUGWUFpBm7WseBTfujGsiBlAzOmE7YFkckLtBcOiT5sHSTGslpnRo7wGSRjLIIWUEi
         VL7DHR0O+MzBLrTh4ocx1UztOhBuRVQpJzlHJ4BnwQoUItR/hIiiGq9j4PYzAE5bFnmU
         escIybQ7AQ3yLW24tjAms7195seLCvxvA78tSIg86mkqMutL5vH2C5nOQDkVih0QdRO8
         IMkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796208234; x=1796813034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bLLuTnimCcZ+4iaZx2JhcONnQmOniI5oqdhClJf1nxU=;
        b=V5L+AqA1Obp6HYGkgIX1pecvLrfvW6s8qW9wcWudFnJWVWFMPaZhtOUuu++sbwO6Lm
         WVI0g1ElyAC3zGXwdfSVf5/dvVV2yE/bPqSJXGvAAdwLPh4BofMykPwJ+jy13+RMnBuO
         ttn+q4xzTAaJlCBoFT1Kpug7v0hGe6ZgeUJU4/pwki0/gmy/cewKmvxEEdVFIULZCHbm
         oedUNP82OXJPF1oSF+5KV14fLl4i4SFxKefyPpLeqUUihAv/mFCcxUMnQfU5j/sKEIuW
         MEDnIpbPQNPow4LJ0I4dxNozM/oYvWDtDao0OwdNTVbcsS0cLSqnv/O3ENsW7qV1u9mZ
         RQYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208234; x=1796813034;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bLLuTnimCcZ+4iaZx2JhcONnQmOniI5oqdhClJf1nxU=;
        b=fOeBPabLF/yr/9JeJaRNcWqUu99DVXyulZsdsm0FoSrchU2Rvu2UvxKdvtzptR5orr
         2syiX3vznbQ5mLgm5TB2ZoAyWNdh8X+Dj0iNQ/kNyanLVAMci3Tmkq8j36lZOMWMl5Pw
         hoRuejEMkC+j6s4h3ZdBnhT88YtHJGBdKvQeobIUPxyB+pO4JJMqb378wVtspj2YpAGu
         tOdNTDpFM9oNNwpUZhiL3C8UtLmj4FwLXiMt/iep89X+kJqK7qwOr+IVM8lfNp/z8b4f
         GdHKcG84zN4c8q2mnGvtnslPKVwJbK691wldMgL2H8HB3XoCL78cPVGMlqGkVSrDIEEJ
         QZcQ==
X-Forwarded-Encrypted: i=1; AL+hErHYzxoSvId+dVl2XAvDidUQ5u2JAleDO+d2THTw2yJrRfwT49HwWrc/9oma6EaAFO3kxdlsdNTxz+RyEnhfLADa1w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/TRdSCzryVqUVlgtRI+kCSUJ/Nv4IYw+v2iXG+3o4mulN83Tkv
	+A8nHdU7NYvgX+YQMfdP9uMuMbds6LqRgOOgqkWtsoCVDJiQMeeTlyv2GQi7MAZoJG3UyX4T5tt
	W+mSXneuj6nNVlJYlUfrDFMTz4R82rssjgwTOfWS1yw==
X-Gm-Gg: AZFdTZc+HOqZ1UDVKeRfGJIYWPA1GO8oWHd30qq4RBz0ko+5qYAm2YtQS2tqefTjcNY
	i3ZLuEix1vHvTswJs2u0YNCsckQiWdgkyxs5u5CHB0TN3qDEl1SpZ/0yTktOMoebJQD+yCrNPqk
	M5urW2lHmMznIEDvYyxim/1RPK8a1o4+1DuvJa9Dpgg7RpA2s3AnsXSBVsfIG3sXXoHuxyhLmoj
	2LqhmXPIb4CQH5l+fsZ8GTU8NAY+lmtflNKmxJ0/FmzcbNTU04BpmSkZV8fXtKUenSVbxz84myW
	N64O4xoW+ie0FQv+4Tv2yllRmEsC0ptFFPo+TX1Ht5hG6h0HMg1SuV5OlWxp3kUgALDnKLm5tjd
	kCaTsXatqX9XjpBiDpEY57Mp39+P1bPGDK98Bi/f/beJqxhtmSDxNDOvI6/6fjn0XAIanCCc=
X-Received: by 2002:a05:6402:24a3:b0:6bb:3e3f:52ec with SMTP id
 4fb4d7f45d1cf-6bb3e3f5e7dmr15527341a12.22.1796208234083; Wed, 02 Dec 2026
 02:43:54 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-lga-usbphy-init-v1-1-1de4e0e6b191@linaro.org>
In-Reply-To: <20261119-lga-usbphy-init-v1-1-1de4e0e6b191@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 2 Dec 2026 10:43:40 +0000
X-Gm-Features: Aa3M54p5Qv6qOQ6oU74Qxaz0LjGu6d2D09uvGvTQO6hcunJTobsX1ahMILiwYMk
Message-ID: <CADrjBPoYPBB8CZS80xRXHQCfQWPyc1U7wjc9cTx6wqWML6FQeg@mail.gmail.com>
Subject: Re: [PATCH] phy: phy-google-usb: reset USB3 PHY before init
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, RD Babiera <rdbabiera@google.com>, 
	Neill Kapron <nkapron@google.com>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-phy@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 19 Nov 2026 at 10:47, Andr=C3=A9 Draszik <andre.draszik@linaro.org>=
 wrote:
>
> google_usb3_phy_init() assumes that the PHY is in reset and that the
> Type-C Assist (TCA) block is in its power-on state. Neither is the
> case when the driver probes for the first time on Pixel 10, where the
> boot loader has used USB before: the PHY is out of reset and
> operational (lane0 phystatus is low right away, whereas it takes about
> 12ms for a PHY that really was in reset), and the TCA has been
> switched to USB already (TCA_TCPC reads 0x1).
>
> When the PHY is initialised in that state, the soft reset of the DWC3
> controller hangs in about one out of four boots on blazer (Pixel 10
> Pro, 12 of 50 boots), with DCTL.CSFTRST still set seconds later:
>
>     dwc3-google c400000.usb: DWC3 controller soft reset failed.
>     dwc3-google c400000.usb: error -ETIMEDOUT: failed to initialize core
>
> In addition, google_usb3_phy_power_on() waits for the TCA to report
> that the transition to 'no connection' has completed. The TCA starts
> that transition by itself after a power-on reset (TCA_TCPC resets to a
> request for it). Without a power-on reset there is no such transition,
> and the wait only succeeds as long as the event is still pending from
> earlier. Just asserting the PHY resets before initialising the PHY is
> therefore not enough: the event was gone in 8 of 32 boots then, and
> powering on the PHY failed with "PoR->NC transition timeout".
>
> So, before initialising the PHY:
> * assert its resets and drop the reference clock request, which is the
>   state google_usb3_phy_exit() leaves the PHY in
> * clear the TCA's events and request the transition to 'no
>   connection', so that google_usb3_phy_power_on() waits for a
>   transition that this initialisation has caused
>
> The resets are kept asserted for 1ms. That is the duration that has
> been tested, not a documented requirement.
>
> With this, USB came up in 20 of 20 boots on blazer, and in 25 of 25
> re-probes of the controller (unbind and bind of dwc3-google).
>
> Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB =
PHY driver")
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

> For now, I've not added stable@ as the phy driver only exists since
> 7.4-rc1. If this patch isn't applied before 7.4 comes out, it'll need
> the tag.
> ---
>  drivers/phy/phy-google-usb.c | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
>
> diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
> index 2acdb2b0e534..4d70b2f1cfe3 100644
> --- a/drivers/phy/phy-google-usb.c
> +++ b/drivers/phy/phy-google-usb.c
> @@ -8,6 +8,7 @@
>  #include <linux/bitfield.h>
>  #include <linux/cleanup.h>
>  #include <linux/clk.h>
> +#include <linux/delay.h>
>  #include <linux/io.h>
>  #include <linux/iopoll.h>
>  #include <linux/kernel.h>
> @@ -366,6 +367,25 @@ static int google_usb3_phy_init(struct phy *_phy)
>                 return 0;
>         }
>
> +       /*
> +        * The PHY might be running already, e.g. because the boot loader=
 has
> +        * used USB. Start from the state google_usb3_phy_exit() leaves i=
t in.
> +        */
> +       ret =3D reset_control_bulk_assert(inst->num_rsts, inst->rsts);
> +       if (ret)
> +               return ret;
> +       set_pmgt_ref_clk_req_n(gphy, false);
> +       usleep_range(1000, 2000);
> +
> +       /*
> +        * Request the transition to 'no connection' the TCA does by itse=
lf
> +        * after a power-on reset, and clear the events of what happened
> +        * before: google_usb3_phy_power_on() waits for it to complete.
> +        */
> +       reg =3D readl(gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
> +       writel(reg, gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
> +       writel(TCA_TCPC_VALID, gphy->usb3_tca_base + TCA_TCPC_OFFSET);
> +
>         reg =3D readl(gphy->usb3_tca_base + TCA_CTRLSYNCMODE_CFG1_OFFSET)=
;
>         reg &=3D ~TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL;
>         reg |=3D FIELD_PREP(TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL,
>
> ---
> base-commit: 749a4de370409464cf8501ec5b2451df45c84eb4
> change-id: 20261119-lga-usbphy-init-a624836eff26
>
> Best regards,
> --
> Andr=C3=A9 Draszik <andre.draszik@linaro.org>
>
