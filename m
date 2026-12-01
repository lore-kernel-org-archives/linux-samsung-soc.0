Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796168042;
	b=RQcg2lcVqURqBabB1aNFL614cHIKE37Pm1zt4x1jnHqtKQObgaQ9o1O8ZVCkyxjwZKxx
	 qagaDb5ykqqYPPiDBjxdreqcIVWqoOhodBHRDe/gKsx8BL6dH5Qtm2iZ1vUY+krbK/lLw
	 Tn/kvUJYKDWuBCzuWrh+LcmQ7bfLY3c+hIUi7YYjd8LsEXDr3e0eMJ3q+G34YBFyUk6/K
	 rt9F+nAwrI2MN1SuQtlcmcaQHoDF2zpuF8eEKG8+vESEDoI5e+XElJGSYla64DQSN0wt0
	 5dtNrjpxvR1Q0S3x++ERJn+b7dNyyRdGlbrMF4QDacHbA6sgNtN3FXrIfW0slrmg1zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6hrPZZBxl/YVciIXNF/KPkD6gFAfm+weOZalND6IwBU=;
	b=bAZBJ7TLsIYVcfMSCHVS3aE3rH/Kx7AiUc/72+bmlqHNXWjSjIUGhFLYvtp3SEsSfwf5
	 t8DkuQQr6vCV5kg+Kx7N/W/n1Y2+PNoEWuyyZtXPtn6gHfWIDyKwROq7uhpS3ZFJpPw6z
	 zga93GI8q5wUmoPzORvmDnd2TbCHIH8ehcWKN5D7ettDaTvY0WW5Sv5kYR6IlA9L2M0Xl
	 S6oDXBwh14kCIAJonVbla0jRfFMHsZ17clO4gX9QkNqz/XksM/m47xRVVvzTYUyDghKmR
	 S1YXVSz1ZXbAYoKexdp6Z4Tn9WGdd7/R2dhigVhLxZOb84yFRpm98xWXKj5w3wOA99w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ay7b5DTD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 228F5606A31A
	for <linux-samsung-soc@vger.kernel.org>; Tue,  1 Dec 2026 23:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 228F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ay7b5DTD
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-57ed36fe509so1379708b6e.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 01 Dec 2026 15:34:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796168041; cv=none;
        d=google.com; s=arc-20260327;
        b=OSfGH+a0L/XHrF35QQg/v2iE5OzrbZsrdgmr7wdCPHDr69JmESP3TjBwUw6eThDBT9
         5SKUOqjoPY+vj1JB7y61uzfKisMxpAxSEKuAyy9TG+iYbgQERhjNpQPIfvlI2C1TL8/C
         uIBEb32pZG/KKtJ/m6udRFCxcrTnIvOtF5exLsP5C/ZkZbzCqpgHcjDXpYCiWsJnU9Dc
         vgE+b0mzMqJFUrUVJZgM3xlxeAwQKkS+ZYO1Jx50OovU5poyZj0yqyv7QFJVCeKql7F5
         bmplAq/qa/2oCfvo/xbYuFwgbRqNrnV41DRCbc58qbYONVpLZUhbQMjILVl+6br1lu7+
         ttYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6hrPZZBxl/YVciIXNF/KPkD6gFAfm+weOZalND6IwBU=;
        fh=3HV9DqwLvtTlRhttakZ3nXKdX0D32oR8TGprkUQDCm8=;
        b=FwqGv2qktsASEd79+G580nlxv14tFo5s48kXNTPeCgw9uNru+HQZm2Ieu2WSwsPSjl
         3IuzOuBJHmNUSAcxbJ3t49HFpqtdRoAcLsAn7U+tn7lGhB4v8LmkCDKxfYxylFuoZm90
         WCjze6+D0NYQLiMJy6ZQVxn5n6H+Q9oMcR4Hdj6K4uXkmR4o27DbFyqWzjmcTRFg1dA1
         CqohMH+6gVTHxiW5v3KoEEAbGFtZf2KR/f824YuhEqTsM7V8aEO6iDsh4ZFQgjVBPLzZ
         hS8ltWe98Na4cmzit6fl6wIfXbc1we0J/uw5IBM+0QlrlcXU/SN+vVvClpNj1HzCNQU+
         DAhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796168041; x=1796772841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6hrPZZBxl/YVciIXNF/KPkD6gFAfm+weOZalND6IwBU=;
        b=Ay7b5DTDK6i4pz1/ZPX3E8FTc87ltt1kN0noZvR6eJdlDYNc6zworFQ2oe7nkkokLY
         1Bz093RHGpIh0zJn22isHAgXHo58s2AvCkROzSdArHcbn6aPikuu7BCrMBuFg1nrm/2c
         Job3hfgr9IHetqqftfeFKn7MjL3DewaXdAxS9zg93JSSTpQ1f1XIwzWyuFaSwkYmI05r
         5V+BZSxtqJdY0IWh07ulMR+UlYSutJ9mA+vwh1gcL2iy65GKCQjel45kVWDX9wCycROe
         gD8V9rXwDw4eSYoI819CkjWW6inyfyMXvFqYmq1AcZrGgxMgQf8Yh2m1FtiaVTzB+O18
         yKHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796168041; x=1796772841;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6hrPZZBxl/YVciIXNF/KPkD6gFAfm+weOZalND6IwBU=;
        b=TWwC2908IB66H96nWoUEm4DQLnewlTMay8wuN/NMP8KO8kt8EKaLzgsIRk8KPmHPqg
         1GTDYO0vT5effsq/1F2/sG/4XXoFKRBQIIoyliNVV3oEHs9y6WwNUgyqVYi8Wy38W+TA
         kcsIzLUuY9e8s267a2qay3NO5fBb71HoIEJvLzj7Gr+To5oOmf/xL4meDeB0Nrhnui3C
         7t/XMWAr3vxOffp8zsRSx5vVVpt9uvIWsvQgMsJ/Zb4v/mGSvxnBdVpm6mK5sXAV1uFU
         xJiB+IHtnGU0WC2V0Tkez7H7OYZpj04FSVC7RlzpExDZEl5dslt6bHAYywvd7oXksY2O
         dyrw==
X-Forwarded-Encrypted: i=1; AL+hErEtVcFgyfSQGGak2C7N2fqUbVsdZHfRIyFsNOVZzlQoElMiRFC002wELmjg6++TmAGZ9xsS2OCL6+GICJHaowyUsg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Lh1BZyIK3w12lt/q4Ko9Tv6BAUwdmTaqQkgwWa/fcmnyTTMkm
	v65RwrVU+t7RGYJ0d2Iq6ccukWV+ysyTvygWpaOoGmkd2FHfALq0WkBWVO7GwWPh9lIGx8apDXc
	J8RLC/ZUQG65OFFW5guJ3+ywPXj/A1e3JXoLlfG1R
X-Gm-Gg: AZFdTZflSqicN2E6B1sbeqe4IyXokavDvAIp0rdwLiga2m0rfnR4joBp3Z2hVmdjfS6
	VmGeUAg0qJVjRWmol/A1rGqeZSUqykcGMgzG95UFS9jciw3sRxLmdseX9dj+//z1XSeru3t9fwQ
	AVjn7lLcXpD5LdALBd/2kBkBslzkf6a5S/vSX9vzM5kbWvp6qNZrf00s+jxMyR+79TsR4j0neaa
	amrNZ8+t2n/NsVUDC2KqGl7kqJifL0M6ymGrYQCn2isp0FUPnbdg4VOCN2l1xU3vT5Ubni6OWQq
	C4kjtlbkVNS7qSJkFmu6iaSEYZGvqnYg3fwwUZoI9ItzxSaOncegQHb4qHtiqncAomPL5txfBix
	x6VH+itr0bL7VKxvWrHjX3rTKh51uqMq8ptzHQvzwjNLv8uQz9wu2vrRg1ZvzETm6IlA=
X-Received: by 2002:a05:6808:23ca:b0:4b5:5bfd:518f with SMTP id
 5614622812f47-57a08917887mr46974403b6e.21.1796168040508; Tue, 01 Dec 2026
 15:34:00 -0800 (PST)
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
From: RD Babiera <rdbabiera@google.com>
Date: Tue, 1 Dec 2026 15:33:49 -0800
X-Gm-Features: Aa3M54phvAhw7Hz9EPNNPnAG8f_2vQUdjbx-tIDsNoMUu7biJ3JOVsh2pA-OSvY
Message-ID: <CALzBnUFxSotjhZSFc2y===DuvAusxiq_Ft6dSNW6rzmbbD5pQg@mail.gmail.com>
Subject: Re: [PATCH] phy: phy-google-usb: reset USB3 PHY before init
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Neill Kapron <nkapron@google.com>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-phy@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andr=C3=A9,

Thanks for taking the time to track and test this issue.

Adding my observations below:

On Thu, Nov 19, 2026 at 2:47=E2=80=AFAM Andr=C3=A9 Draszik <andre.draszik@l=
inaro.org> wrote:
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

Reviewed-by: RD Babiera <rdbabiera@google.com>
Tested-by: RD Babiera <rdbabiera@google.com>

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

There is a workaround for warm boot where if TCA_TCPC is not
its reset value (TCA_TCPC_VALID), then it would be fine to skip
the first wait_tca_xa_ack in google_usb3_phy_power_on.

But, since the register value isn't propagated until reset is lifted,
the DBG_ registers in usb3_tca_base are identical to cold boot
during phy_init() and phy_power_on() with this change.

I tested this on your same test cases=E2=80=94validating bootloader into
fastboot as well as unbinding and rebinding dwc3-google with the
power domain held on, and superspeed enumeration recovered in
all cases.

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

Best,
RD
