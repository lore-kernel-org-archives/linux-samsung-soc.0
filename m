Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211166;
	b=qc1IT1ypOW7T0W35NCPKp+QpNMV+2x3qfuifffKvHM7bduDYnlB0bmuGtWIeMZcNw2Qz
	 sPSAjPaZv28GFbtZOGXdZCqWcHWHTWeWGmBVSXZ41AyyyXOTqZjLIONzp+Nm1DTpSLB0e
	 IiSK/Jg374xRKvDtCof/wSTA+NIo5UzP+5xnS1Wydmwd8Vvo0HPjDFSa3E4mnLGwuU7pl
	 a1llKH1iPu0VnKs44lyF9kJC8NBZTIevI31i17DiQxTNXHF2zyJ/R8y7YlLaJW1FqSn+1
	 JVRfJyEDtoWZ13Inb5i0Fic9JLq3ME7WohpomYvcDhqB2AZwy8XHEULYHNNqcGT+0TQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
	b=BtNHVc3G9CVQ5+uH5+sr/+PsTo4TR1o19VVk1vTKQjbhTvUzjlUnZOxenxcoG7khO6vj
	 elxZ321p8SI7FaejxM+IyKyx3QemJelpiXLqYs1+F1l8spBqDZ8EU0IEbOjQXs4m62u6f
	 u0VXvpe1pLf8k16/0QXTHErVSBmaeFUyQcqfDwrTj7uU3xKgPm/dpjK18HKrctQHh3WG1
	 hcFPmzttPIMhavCYuO5Pj1g54HR9DN0ANuY3Vd4xpFHTaVLQy/a63T4QlpoyuXgmBpGi1
	 iz/1aAbbeAS1s8NrfQ5lcI94J+BVXgZytJOkmyNU77+wPGRvz3i9VBi754RM7qEL9zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xiSmSXFr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCEA606A322
	for <linux-samsung-soc@vger.kernel.org>; Wed,  2 Dec 2026 11:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CCEA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xiSmSXFr
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so9395177a12.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 02 Dec 2026 03:32:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796211165; cv=none;
        d=google.com; s=arc-20260327;
        b=TBT0FDMpV6TWraU1qrsh19G/83SCF4VqVvjCyzK6fGT+S7vRyT/EeTqGHSEqVd6QVA
         4AyFy6iAwXJ0m55D5V0jb33+67nvwfCyUS4ozUh/GKYpeiKlAWXBlp9fXexSvg17qpYH
         Z/TMJFTKNMOswarSC/yjy5sruuVb2KnAezN2t6elqRkpLm0kOBBxwyHbKFa7ranbbTt4
         4IwujcTtjDNOAPfF4ok/+j8CYQXy1852vYk2gN0qJhKDnWHWTekPTGMyh89geqX1SIwG
         HenTjPlzrXfn9jyBeQZD1UY1uS68fi4eThBXnUY1J8CewJ3yDsGhJFlY8jMgUWMhHO2M
         bsZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
        fh=m8Qc0/YmhUXicFJRaGrMAIWl5xR9has4Q2w+yzircrA=;
        b=bLZ1bBqfZYqmBi7zayGiFz3Xi1ud4xOdEcRAesBfNIsOLtJtNBjYj1K6269nj7bUZz
         U0JjjNyC6uXv6MXjf/CnxRJ0fK16Z49nSIaYVitARY+TW82EBzi5974YluLzoGQjJc1w
         HyO5sbH/9JSFARecjnBa9EzIP0ub5mdyiG1Q4WuSeFWn5SF6UIoM21LZ+MXgAfSznEqo
         2dA9HzsVN2OUpSex+1mlfDhMFlfLhrMBu3bB3D/2zIAF3T5cMLeXPL1q768pmE74Mjn3
         zWK43KlxsAV12N3DVHn96iTvd4Y34ctMzzzWxZ4xAVdQLYYvCsGT/Dc65usYzoKp8vAE
         dSeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796211165; x=1796815965; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
        b=xiSmSXFro/HLwLzB3JlwqiYXcJg4e15g8NRRi+SmBOLRx/v5kxacfmQ8ldoHJcNpSi
         9GIlt0R529deeamFvvWY/85BL1YmoM3EPC61QWZ/JpNytiGJ1CaUNZqNYJvmECpQzcpi
         HiSNjaD78/DpS7yZVkQJI7b6Ld3pspvug6XodDK4Fnh25bK95fpY19d7H/OdSJmR85sV
         oHgcEdY85K4euiHMKu4WWGLIm5ngY3XWBtRPzRxGyauUsskgG6Tm9BkMBnHX8qDNwAj+
         Vcly2Tao/SitLviymNmjll80Dns4Zvve8JfWY2U0HNbGCTHUoaoXaQBnGslNaOmKUo7A
         zyVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211165; x=1796815965;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
        b=RgEl74MWL13PhyYplAII6BbKnWIMybY5r0XA6MMJ9Fe86rl9E9o7m0MUOpLqgERWll
         sQGjJ/tMdEKiVqNzFVNAO2IL5Ik4MidrPFrr9icIOrsLpY3Ibb7yNWU2MgMrlndDufzd
         O6bt84usuCGZHSi+TsLHDiVzX+BMT/F1LGMwfzPbYz/JBcYWAISpjBRmLUPXXCoS6wWt
         SEWjt3wnrD+2+uS9nwiGZOroXFAsBNKMGxy20pQqFZm2TEafC8LzmlUI8DtcaI89kMx1
         OaDL2zwbVaH4/C9KxNI20gu/tm0WAEa7RzJflwS7drmaNdHnXCwC7uOJQpPQ8uyztAdO
         CSyA==
X-Forwarded-Encrypted: i=1; AL+hErHFVjGX/6KpDeg2E8qyifkUZ175Ek7Uhmy0MtdFM/BzTdia3CkEV2TAYGwgnhPxQuwAF8LGefKDkapXfi8mvtOh9w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+FPolE68gMEqfJV0LUGemAaM080iCszGHpErBcPqTE2qwKWzBl
	ZeSv8PjpbLZ2AZd/WLVR+3WgFaf/+0nqIyMEPZyAdL3xwo5MyK/eX9lhlx67CvwEFsutfsZhYGt
	cjrTe8fn0BKVb1bzG9U1miNZ7km/enQ8fMlkMHqXfSw==
X-Gm-Gg: AZFdTZepmSVvlHRKEznpihzIH+5npR9POmZSQWT5TuuxNBJCTO2RttffEyZLdLHK3K6
	Lle4/fY5nZUYPsYBk7Xjo9k34KWrQNmGiQ1jyp7jxufFJasgb7vIEccwkbhM0vc5heZ6pbQ6res
	g/qtG/SE0cLtlOHMSlraSOWBzOSJjDXikW86HLZqL8yt0bNegXxlSLYRr4fj/rwA+ORY+FLIDpY
	VxV/KEYfGq60i2aqjBppaO52fxJeOC0Gj42Tc/1kXyXpVfPfgCsN/LUj9dGTSi1HaBGBw6TV/OL
	RNe7VtKAr99yPAgplMJzSXCgYgVLU883KgQw9BhV6zJuP6FGlKINCb2BoOA8mQv9LCHYnQgri9B
	LmEG3cI5RHhhuIdY2sDVGmVhX6IF9C0i6tj1w0MHau9qRlZg+rQODS5WlBS6y/yAydCFYXRg=
X-Received: by 2002:a05:6402:2422:b0:6bc:6c6b:350e with SMTP id
 4fb4d7f45d1cf-6bc6c6b3638mr1007642a12.19.1796211164704; Wed, 02 Dec 2026
 03:32:44 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130225428.99361-1-irogers@google.com> <20261130225428.99361-6-irogers@google.com>
In-Reply-To: <20261130225428.99361-6-irogers@google.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 2 Dec 2026 11:32:33 +0000
X-Gm-Features: Aa3M54pSm28VwOm1mK0wBRDpbKsj1PSTRmhIP6OIaNEZZdTxpiW2WmIpnOz-m3A
Message-ID: <CADrjBPrJu-yUZgV9M0Cv6Ppbedd=Wcb50Za11TJgxZFPCz8pTg@mail.gmail.com>
Subject: Re: [PATCH 05/10] phy: google: usb: Set .owner = THIS_MODULE
To: Ian Rogers <irogers@google.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Roy Luo <royluo@google.com>, 
	Joy Chakraborty <joychakr@google.com>, Naveen Kumar <mnkumar@google.com>, 
	RD Babiera <rdbabiera@google.com>, Neill Kapron <nkapron@google.com>, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 22:54, Ian Rogers <irogers@google.com> wrote:
>
> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
> the PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
>
> Set .owner = THIS_MODULE in google_usb2_phy_ops and google_usb3_phy_ops,
> found with Clang's require_explicit_initialization attribute.
>
> Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
> Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/phy/phy-google-usb.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
> index 2acdb2b0e534..b820b1e34ad9 100644
> --- a/drivers/phy/phy-google-usb.c
> +++ b/drivers/phy/phy-google-usb.c
> @@ -348,6 +348,7 @@ static int google_usb2_phy_exit(struct phy *_phy)
>  static const struct phy_ops google_usb2_phy_ops = {
>         .init           = google_usb2_phy_init,
>         .exit           = google_usb2_phy_exit,
> +       .owner          = THIS_MODULE,
>  };
>
>  static int google_usb3_phy_init(struct phy *_phy)
> @@ -470,6 +471,7 @@ static const struct phy_ops google_usb3_phy_ops = {
>         .init           = google_usb3_phy_init,
>         .exit           = google_usb3_phy_exit,
>         .power_on       = google_usb3_phy_power_on,
> +       .owner          = THIS_MODULE,
>  };
>
>  static struct phy *google_usb_phy_xlate(struct device *dev,
> --
> 2.56.1.839.g22a8290db9-goog
>
