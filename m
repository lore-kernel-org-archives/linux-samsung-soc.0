Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138895;
	b=4zlqWS5l/uuIwl0d499s830ROdXT8Du++Vuh48I4AU6jZVv/44Y9uJ71Cy6KClK0Ovzd
	 5ZUzRvMnYK1DjEvKUWU46ksxWgc/58oKllkWNK6dMDLCNnV1OmDwS8NG8rryzjnk+rn0Y
	 BJV7hzhdqK/UL+9vhUIRMBPxplSoZrTYC9PxmOXZFc+4GZK3leENkyfYk0Tr/dOfcWptq
	 roVByXY4wnw5BklqhUiWiDu186R9Y41F/czKfcmtDR6hemTK7dBkISUy2GJUas03kvukt
	 qepCLjIoIi/IdwSy+frZ+h+YlVynOmexvq3QdB2TFYSL7mDDNr+Q8wGZ33ky2oA4NyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
	b=txALKXbPLg51dFMfp3Ql2AVTV8QCIpluqeVRyjnRQVrKj5aC/kNyOg8eEO9mNkGswpvk
	 8NhbkRhdOn5osiGqsQb8GUBTiW3b7NFtFd/2cBg/DYkWaCwDCr0Xltu7B2tMtrnUJB3r5
	 8hTKVmrlCozwvULMbzLcC+P3nso56n3aFvs+jSOtPCG1oAayiPqvDM0ZN0ihm+PcZSu1o
	 aRWHzX3ufV8DlYTDvPyah/ejxPOrnYPhbdZzg//WPU1U7sn4SLJi6VDotjFPNaJhK+tkQ
	 9fonw3KMkJIIS39TMe7uhJpYDsFbShTmDxzYrthtVwbNMLVkYyKqaPzAAgxfJejbCfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aVn8vLyV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B3B606A320
	for <linux-samsung-soc@vger.kernel.org>; Tue,  1 Dec 2026 15:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B3B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aVn8vLyV
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso7726106a12.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 01 Dec 2026 07:28:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138893; cv=none;
        d=google.com; s=arc-20260327;
        b=kTETpefH8CJ6hKqNT8XmMIoBrfsDdQcvd8QPNSC0Lqv8X7GLaHSIXktJOdhwbG/E9V
         qOgCfYDkqIJRujiHm5/JVkCn3kWxZi4+ZoOYRVvRw8mnu67VjedmNIlKTKlOoZgKWWds
         W6oH5PI7vqYlTuVKml/l7497ldXD8Y6+ejV1cn7Hr0XYncQ0fXobNTH+KLN63B3TQT+Y
         0mbn+tujBFu+XfN9N8+ksWSVuuKlZpqXuMb83nMWCydhxZx3KbJl/LXtsrayPfqs3VTt
         v+2ldK0KBxRadWMwvWzZTg/BGICOiBSvlTHKBcDYoxQ5tocVD5XWOr/gjg3jddwC8fTo
         6RHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        fh=J2/tFFbHssmDUwYGtyMNVryH7LUCFTRQjznslmD6RiY=;
        b=f6u9Qw60SFOKwi3Dh+B/UKUeQI6DpAEmFMRVD3YpltzI/cmKelUxdt8YWo6R+h1GaS
         UV7nmfiD/HqLmaEqbie04Rbi0CkBtnxAj7TRhHXeofiS2Ly7cA8A/vfdomKr05ZoBc/U
         DAk7K3lftB3tzgn2eOyA74aB7Sa9FyJi1aXgH9gwuysXkLtOm+QWwB6xSlMXbKRJZTld
         gkFtpuQ03s7+AQ9S7rEWKHdi7O7gkagqKSLV/BbBGAsqFSKUfUgPRSTeKZ1vsztieCJz
         StDhGCeAB0bKW275TYF7EbX371GXhi8taSAoWZFxatF12Tl9iUmCvzMFsXJTrH4q5mey
         GkoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796138893; x=1796743693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        b=aVn8vLyVQuJO9B46hwxs6531FJp90Ifbw43xak8lBp/aMXJFsROvy2ffb5WMcmjeqt
         tv5eNobrQMUuu3jmpwfywBJ+aDDKmVFsuPCp6mbaKkg+WKeQWgqWfelTtOkrejcBdKtH
         YehtNoCulTGgx962kxfq6flIMoLNo3kvCzWi9gwl2D/irSa7ek29LwZ/vEZW0u7g5Hdd
         u7REK+UoA1hLvfg/NBqSsrUHopgIlaKMmE2h0dNXgFOnQU/fCWnYN4mEljAXzwIPXRik
         xAu3MOLIwVUWJ3H4yE+oQ6T7X0inGGCj3xzMy3cUcoKKV4dGRitDWxWHLop/Y2qt5UAX
         l+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138893; x=1796743693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        b=IAH6F00cFjzBgJqKKpI6+DnTu0X9/SYzOYngDxk1fp/iyUGjFQ0H2w+DIunWFAM0q6
         ex4TCEhFdvfjJXV2vjUinUMuJBHM3knDpFWHAH/GKXl1hUH6HQ9arpUoLiY0l3KAdASb
         291coQZvw3kXzkGCCAb8GhwwlEoe+VhObWSBjnb8tUwhx9iZ/LemUz76Y9mFKLgyZE6y
         IMxCrgaUuruSIaDMFkQevjcCFYR413Nr+2ZncET7inKEEkasg/71fOmZZLHIaKJvFvfP
         9orFNTJC7DJOjltHI1zJVJh4QZ/7yeofBB4Jqki+BP5m5b5/o1h+noSCyMt9xVCCUzGO
         wI1g==
X-Forwarded-Encrypted: i=1; AL+hErGDFcenvnqrRtEuj7vIgX3fl4AkvUcCFAlQznjN0VCu+huDEnT419TxbcWEpLif68uO3UJLa/pKnTw5/fL0uYliDg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9kYZvoKzGgbbRRR/wzUiCuC/FefaQUWMRuREiM4bj8VxfQluRF
	7xX8uHtHnMYtlrilhmjLXCTvvmnS0/C8zl987i4yhjnsuwXTwxJMUTEqlXT3wJd1095jbMWWvg3
	Y13PGeR5FI4BsSQNqLuzROSFIW7lLtRiIcMDF2wIhQw==
X-Gm-Gg: AZFdTZeIqPUa63iUrHg0nLu90VOjCtVITEBHzYJvmxWcP1C/G6RvtnhDhf/X1gE25+o
	VZJKjirxcNQIIwKlxZlEivXVf6HJtrMdWtngVyR5p2ZsT2B9My4ogLzq1pRais1DCbDeELBx7NZ
	RAxnXEBsfz56VrXdHAGDiieoKNVD2X/EJDl3g5xKGz+6JsJ7gx70XXfAf37mn+aAdM42ChL6ALL
	JNdYaJK1OLzHcKRtOTQ/8zAF7a/r7EctnCLV2guGixczdud5P6215Zd/wgHip5936eFAR+loMj3
	AvBFHLPUaXMrUEWvaHxi0iew41hDwCwnYF/y3Z7xlfdjhwDsDCVoKc6oNiGNUBzADTWNWtUG8jF
	c1gqygor9CaazkPsSrDsh4Up9JxhNGLt5sTRWX0yz4JKDSR80GsXSZ3MPwSCn4sjginewZcg=
X-Received: by 2002:a05:6402:400d:b0:6ba:7ab7:b44a with SMTP id
 4fb4d7f45d1cf-6ba7ab7b952mr23247094a12.20.1796138893087; Tue, 01 Dec 2026
 07:28:13 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org> <20261127-gs101-ufs-phy-oob-v1-1-144b0e04c3a8@linaro.org>
In-Reply-To: <20261127-gs101-ufs-phy-oob-v1-1-144b0e04c3a8@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Tue, 1 Dec 2026 15:28:01 +0000
X-Gm-Features: Aa3M54pxbxQcbnRE7MGmzr1WmY3px18z1ydVQxcy4qXzSrVj76vKdfCLI0nGHu4
Message-ID: <CADrjBPpzvtujE2PBEQgQgH1x8T3jvZ6q+Ot9RSHz7gsjvudKyQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] phy: samsung: gs101-ufs: terminate pre_pwr_hs config
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 27 Nov 2026 at 10:40, Andr=C3=A9 Draszik <andre.draszik@linaro.org>=
 wrote:
>
> Booting a gs101 platform with KASAN triggers a global-out-of-bounds
> read during UFS PHY calibration:
>
>     BUG: KASAN: global-out-of-bounds in
>      samsung_ufs_phy_calibrate+0x144/0x530
>     Read of size 1 at addr ffff8000825a894d by task (udev-worker)/179
>     Call trace:
>      kasan_report+0xb0/0x108
>      __asan_load1+0x98/0xa0
>      samsung_ufs_phy_calibrate+0x144/0x530
>      phy_calibrate+0x70/0xc0
>      exynos_ufs_pre_pwr_mode+0x280/0x2b0 [ufs_exynos]
>      exynos_ufs_pwr_change_notify+0x208/0x2b8 [ufs_exynos]
>      ufshcd_change_power_mode+0x58/0xd0
>      ufshcd_config_pwr_mode+0xf4/0x1f0
>      ufshcd_post_device_init+0x2fc/0x4c8
>      ufshcd_init+0x12bc/0x18a0
>      ufshcd_pltfrm_init+0x200/0x3d0
>      exynos_ufs_probe+0x48/0xa0 [ufs_exynos]
>     The buggy address belongs to the variable:
>      tensor_gs101_pre_pwr_hs_config+0x2d/0x40
>
> samsung_ufs_phy_calibrate() iterates through each configuration table
> with for_each_phy_cfg(), stopping only when cfg->id is 0.
> tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel,
> so the loop reads past the end of the two-element array into adjacent
> memory (offset 0x2d is cfg[2].id).
>
> Add the missing END_UFS_PHY_CFG terminator to
> tensor_gs101_pre_pwr_hs_config[].
>
> Fixes: c1cf725db106 ("phy: samsung-ufs: ufs: Add support for gs101 UFS ph=
y tuning")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/phy/samsung/phy-gs101-ufs.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/ph=
y-gs101-ufs.c
> index a15e1f453f7f..d4af94f3fed4 100644
> --- a/drivers/phy/samsung/phy-gs101-ufs.c
> +++ b/drivers/phy/samsung/phy-gs101-ufs.c
> @@ -98,6 +98,7 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_pr=
e_init_cfg[] =3D {
>  static const struct samsung_ufs_phy_cfg tensor_gs101_pre_pwr_hs_config[]=
 =3D {
>         PHY_TRSV_REG_CFG_GS101(0x369, 0x11, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_ANY),
> +       END_UFS_PHY_CFG,
>  };
>
>  /* Calibration for HS mode series A/B */
>
> --
> 2.56.1.839.g22a8290db9-goog
>
