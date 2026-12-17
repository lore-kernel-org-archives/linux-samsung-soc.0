Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547549;
	b=g3B3pOH/+PI2wF7NISWB3T8Qq8uQDkgd/W8FTY2pCmqVZC/wF2sxi/PlxIb6kO6qLA5c
	 3PCMgycFqU28ENvrQjdxo6dhpS6DwyBHbQ7ki9OztwnHurO8gQt1c36IDWJ9xj7efVrCb
	 OgKMhic1XbKi/aShkM1gdxsAalI2ctnNnvuRDwwO1rEYEoCenU5rPhK4qEtLrx8hIcN34
	 3Ek6/FgBM7VVITXQOTu2dGgJWmnQBt57Sw7GJKdnN0xcVs1LORYV6c53R9RwhqmBOq0pJ
	 /oJOPaaPDBxZa7NOcAyDxKZzOuf01X9MqsglPMCb70EruFsqOybCX3NK3vs9TCMjkvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TU99r51yDV3m67o3kvp5T/Yn/K3ATEtVz0RrwVps6Y0=;
	b=M/U65JL8Rww1fIUFmG+F+G1DCH8rhb5xpfeJjaqXU/L6MexPn6Bfl07BD9V+awDDYzjW
	 Pabsyf03e4u+31EbrRkzT+OZY5uM2fuB1s01CnWk1pkjCeerfPM7MocfbXIarUhiOxEiF
	 j/uWZslt+p4qxSmdxR4aLgvL0oJNHjLKIkjogf1i9oIgUxQw0Tbv9USWTq41IWVovspnV
	 T9JfaN4sHbsfBaCEKlVn7Uqg8CT3zvUqVimnBMhe9tc7A69pbNtp2cJO92BZVmZ+LzE2P
	 cv8kNQ9RXaYPnPi2JtQNc4FPS9fTjjnPktlhkQclowx3cDF4jINd5NmAjrQ1pyH3ACA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BpNkL9w6;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82F1606A31D
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 22:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B82F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BpNkL9w6
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a4128725so911980e87.3
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797547547; x=1798152347; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TU99r51yDV3m67o3kvp5T/Yn/K3ATEtVz0RrwVps6Y0=;
        b=BpNkL9w6c1BZdVEv2/smtCdEjD5Jq6adSGdh67aFzIr8mDGfdl1+VLiDLirNihsz8l
         RKUsMn87+PDhdUFTeN384ruF+ACxbRp3X9ZJ/A9ZFp8GxtqqvOHd/qjEtAGi0M4kS0eB
         eknSnp6RmC2FVIeyzUB+mBfUJI2u3yOxUfjhA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547547; x=1798152347;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TU99r51yDV3m67o3kvp5T/Yn/K3ATEtVz0RrwVps6Y0=;
        b=Xx4oiwScj1WujTv1LFNBlp7kaycsEhphVJqz07obi+jQ0nNNGks2rw1fgsdRcYUF38
         ezxv4FYyn0Vxa8khknrkzYjSSgtVQO5VB9z38IARG7Kmi148PjcVq0qC4gQWexhIqJUV
         +IIcu/ekNiwRjdDWidlutYPy1Alyi0uEDq8sORpk6c35jrjPSy9o5tZT3rYsFtqu5jo4
         Ze1zu0Q8RDz1ty9LRi3d0RJQju/+hdImRHshMBZ17xPpDwdSG6kFYgu2WknnnQYvuf3A
         dALt3atYPN961ZBLLeZ7iI0ZfV61Uwhh5ieH0weUT9aNuHlie17rmQzhjoOH22Mhx3wW
         nC/g==
X-Forwarded-Encrypted: i=1; AL+hErF00nH50WUgXqWPYFU0RqJdI0FZv8Dqcgh26OrGe0fS5seKmYl3ynFp1GTTzxw26TnzqxlIw19XTihkPVTy2HSpqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEtlD68UDvdQxotPqap9aCW9+NEiGnW0C2LyOI8hXfZ/LRNUyEw
	0G7p769TLFbGi1gdQhhQQe4dHBuRCNMl+bO3pC5xX5TmnVQ28GKWb0nN8GWd/CIVIBIMwmG5+xi
	ijSrbnZ9V
X-Gm-Gg: AZFdTZcUHYAqloH5oq3K6GiVG1TuaaLprJKfKaNvo6Bw2SfxC9SKgHA/vtKJDTJH94z
	YHdrHtfJy69mARgIqiCQ61fSp8bK1dxA/QAemvlK+oKTpktsIZdpO15ISMTngVaRZiMM7aovrnl
	BU3dwrtnFWj5+kglT3hTgV9QlEVzd4iqUxV8lEDAXje3EH+g2V/mjKZdjm5/5dgyOFJPyEeHJDS
	PCpLZRs5Wm7jQfr3AfJ/N3ZhEhC6ubJEikUhPzllI03YptHtmPwVhQnBb1idrLnMlxZjbJiP1xa
	URj86m6o8ejsNArFpAQmoq5jZmjoffNKBTNn6xIoRnUKy16PKGzj8LRltSn/O2XgPmSVARk3WP1
	Sk2Qxs7KBhIBY7IZOF+Z0KCg2zE0vPTHDfwkI8hRLxxgo3fXJqtjtsPg693fZgXidA2LUPx1un9
	J6ztpuyUoncHX9hq7eL3i8VL6VzPH2jBUa2H3GsFCmmDimRpJ/wXAHK+gsvvOVlVPlPrI7fZLjA
	a8Q6KqMrTLJOZQ6um2ng0CJjcI+O/q8V+0beSp5DJLMlr6OxX6XG9TEmhssCQThG8ez52R0zqlJ
	dqo+slLfpz1446OEmsiIv4JqzrPT9vCEfLj3YKXvTAUV5KnweMWWA0scw1dLEwy/csIE4ZQIPmq
	V+kIN94Z/uq76pg==
X-Received: by 2002:ac2:4f0a:0:b0:5c3:9fa1:f6c8 with SMTP id 2adb3069b0e04-5c55ad89d6cmr820166e87.22.1797547546890;
        Thu, 17 Dec 2026 14:45:46 -0800 (PST)
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com. [209.85.167.47])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027211bsm2062177e87.7.2026.12.17.14.45.46
        for <linux-samsung-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:45:46 -0800 (PST)
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a4128725so911968e87.3
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:45:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHgf/Ov5lawjOpmK6P1O2LiFZjFC85biFzL3uMsZv3KznjUkiILSS4CeXmBLTarPlR8pieE717OH6Lpncxhm4ZJCA==@vger.kernel.org
X-Received: by 2002:a5d:5d85:0:b0:4e5:1d33:66b7 with SMTP id
 ffacd0b85a97d-4ec1d6a4e11mr5463947f8f.34.1797547047902; Thu, 17 Dec 2026
 14:37:27 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216094143.440240-1-vamshigajjela@google.com> <20261216094143.440240-3-vamshigajjela@google.com>
In-Reply-To: <20261216094143.440240-3-vamshigajjela@google.com>
From: Doug Anderson <dianders@chromium.org>
Date: Thu, 17 Dec 2026 14:37:16 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WkVrrvjX75=jTzdaJ97e1vWkUA4OGmvn9zqR+ta-wBoQ@mail.gmail.com>
X-Gm-Features: Aa3M54pwS210mVn7LuxwH9GpibhCGCosc_IatCT_rGHbDfjZjIDOY6ZnPR-6GMg
Message-ID: <CAD=FV=WkVrrvjX75=jTzdaJ97e1vWkUA4OGmvn9zqR+ta-wBoQ@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] spmi: Add SmartDV SPMI controller driver
To: Vamshi Gajjela <vamshigajjela@google.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, google-soc@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 16, 2026 at 1:44=E2=80=AFAM Vamshi Gajjela <vamshigajjela@googl=
e.com> wrote:
>
> +static void smartdv_spmi_read_err_status_dump(struct smartdv_spmi *sdrv)
> +{
> +       dev_dbg(sdrv->dev, "No response frame & parity error: %#x\n",
> +               smartdv_spmi_readl(sdrv, REQ_RD_STATUS));
> +       dev_dbg(sdrv->dev, "Read data frame error: %#x\n",
> +               smartdv_spmi_readl(sdrv, RD_ERR_INDEX));

It feels weird that the above two calls are dev_dbg(). Presuambly this
can't be some expected/common error since the only time it's called is
right after you've already made a dev_err() call. Should you promote
those to dev_err() to match?


> +static void smartdv_spmi_read_req_data(struct smartdv_spmi *sdrv, u8 *bu=
f, size_t bc)
> +{
> +       u32 addr =3D REQ_DATA0;
> +       size_t len;
> +       u32 reg;
> +
> +       while (bc) {
> +               len =3D min(bc, sizeof(reg));
> +               reg =3D smartdv_spmi_readl(sdrv, addr);
> +               memcpy(buf, &reg, len);
> +               buf +=3D len;
> +               bc -=3D len;
> +               addr +=3D sizeof(reg);
> +       }
> +}

Officially, the above is broken on big-endian, even if it'll probably
won't ever run on big-endian. I think it's slightly better as:

    __le32 reg;

    len =3D min(bc, sizeof(reg));
    reg =3D cpu_to_le32(smartdv_spmi_readl(sdrv, addr));
    memcpy(buf, &reg, len);


> +static void smartdv_spmi_write_req_data(struct smartdv_spmi *sdrv, const=
 u8 *buf, size_t bc)
> +{
> +       u32 addr =3D REQ_DATA0;
> +       size_t len;
> +       u32 data;
> +
> +       while (bc) {
> +               data =3D 0;
> +               len =3D min(bc, sizeof(data));
> +               memcpy(&data, buf, len);
> +               smartdv_spmi_writel(sdrv, addr, data);
> +               buf +=3D len;
> +               bc -=3D len;
> +               addr +=3D sizeof(data);
> +       }
> +}

Similar to the read function, the above is slightly better as:

    __le32 data =3D 0;

    len =3D min(bc, sizeof(data));
    memcpy(&data, buf, len);
    smartdv_spmi_writel(sdrv, addr, le32_to_cpu(data));


> +static int smartdv_spmi_build_ctrl_reg(struct device *dev,
> +                                      const struct smartdv_spmi_config *=
cfg,
> +                                      unsigned long clk_freq, u32 *ctrl_=
reg)
> +{
> +       u32 max_scl =3D cfg->max_scl_freq ?: SMARTDV_SPMI_MAX_SCL_FREQ;
> +       u32 prescaler =3D 0;
> +
> +       if (max_scl < SMARTDV_SPMI_MIN_SCL_FREQ || max_scl > SMARTDV_SPMI=
_MAX_SCL_FREQ)
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "max_scl_freq %u Hz out of range\n",=
 max_scl);
> +
> +       if (clk_freq < SMARTDV_SPMI_MIN_SCL_FREQ)
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "i_clk rate %lu Hz below minimum SCL=
 %lu Hz\n",
> +                                    clk_freq, SMARTDV_SPMI_MIN_SCL_FREQ)=
;
> +
> +       if (clk_freq > max_scl) {
> +               u64 div =3D DIV_ROUND_UP_ULL(clk_freq, 2U * max_scl);
> +
> +               if (div > FIELD_MAX(SPMI_CONTROL_PRESCALER_MASK))
> +                       return dev_err_probe(dev, -EINVAL,
> +                                            "i_clk rate %lu Hz too high =
for max SCL %u Hz\n",
> +                                            clk_freq, max_scl);
> +               prescaler =3D div;
> +       }
> +
> +       *ctrl_reg =3D FIELD_PREP(SPMI_CONTROL_VERSION_MASK, cfg->spmi_ver=
sion) |
> +                   FIELD_PREP(SPMI_CONTROL_PRESCALER_MASK, prescaler);

FWIW, the fact that we're jamming a "spmi_version" into the hardware
based on a "compatible" string feels really odd to me.

I did a little bit of research here, and it sounds like:
* The controller actually supports talking in both "v1" and "v2" mode,
which is why we program this.
* Whether we're talking in v1 or v2 depends on what else is sitting on
the bus. This is more of a "board-level" decision. Thus, it doesn't
_truly_ fit something decided based on compatible.
* I guess you had a property for this in v1 but you were asked to remove it=
.

Realistically, nobody will ever use "v1" here. I would say it's
slightly better to simply hardcode the "v2" protocol here and take it
out of the "smartdv_spmi_config". If someone ever comes back and has a
reason to use the "v1" protocol, we can evaluate what to do then.


Probably nothing I've said warrants a v4 spin?

I am nowhere near an SPMI expert (this is the first SPMI driver I've
ever looked at) and I haven't manually compared the driver to the
downstream driver or datasheets. However, the driver looks clean and
well-written and I can't spot anything wrong with it. I've also run
this through some amount of AI review and it is similarly happy. I'm
happy enough with:

Reviewed-by: Douglas Anderson <dianders@chromium.org>
