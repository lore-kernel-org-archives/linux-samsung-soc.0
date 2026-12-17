Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496785;
	b=Xki/pdbJkDrhL5V0vZugBYp5tBH+3bMmOnoYAae70qa64ptoS/GUbJuoHtemld9PxdzL
	 RhsuYZAvCYtVF6rwMhVpawlXwIFtLeD6KXy5w+2BuNwc6ae/ID0vjHMlkkfuExhv3xPZ4
	 NUqiLsyy+AXlzbFpbxVUT376FsyrVfdFDzB1BKPtgO3hPILlIvJO4ZayD7YzAQ9jlWkFv
	 rKMwE8NtW+AT1OR4pTyidQ6UuozyUIfXGFHVetmRPWceYyDkEkSn+tlM8B/hLVoKOM7iQ
	 +6Wm50WrA40BA+giKK8oeRUoEQrGhnE2gnN9B8kc5mTifKzv6dJ2qdZt1xCkTz36Djw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XTVEp3k7zC7lq1NHo1ktrl07AORi4/fe78vZp89DMTs=;
	b=LwslOXr21tfk/9QMtYyetgnrRPCCVvi4PrgeQOL8kGMxmyVEcw+06HPZUh8biVUnGrMG
	 NBYD10fWHiIQOx0BbTK4PDDgiWjbsdBBfWSvS3eWonxjarWHMO66B/t6H5wmmWzTwB++z
	 4Hzntnesr/Ww94REmVKux93JCPhvobCMafj/PpZ9I9jd/SmBg6UIqtas3dsGb9Zxx1LXo
	 PZzW4JLda9DixDEl+b96OcZyeL40CrD7GCvBPvGEhI+C3UK9oXDhi0OX4rUXbncwIdUBa
	 uJzSu8SC7z975W5pegTc7D6nTXePif2zOXzG5e/BV66WvT0Xlew6QT/dZFsbvt1g9iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Sa13yLsG;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3F3606A6AA
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 08:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C3F3606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Sa13yLsG
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so3088335e9.2
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 00:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797496784; x=1798101584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTVEp3k7zC7lq1NHo1ktrl07AORi4/fe78vZp89DMTs=;
        b=Sa13yLsGDwZ2ElKLa/WKrnj+FXW8GYKBezc5uO8HPAx6TdZX/SPbq8yDnFg3Eh1LKL
         jaG8KDityUiIsB0DZLmRtbLSLaHBRK0YgBVJf+hSl9Uy2H6/iYJURBbrKS/4ck+KDqpX
         Ou3YzIb9hm9JcuZzr6UxzxIEVYkBGDK/TBfYpiIorqp0lt4vAI0GzLZZsWnwRTFUnMxn
         M4BHGi1sUD7rlnZK/pwaf+N6okX1tRBeR9XpFKQBvsBiKouO4RHkeuJkwnc1gDeI7P+y
         UvFjqUAQ3vmRJMidTKbGO2tIUIPBz/bMgVYny35OpxP/huRUnpFBjzC2UOLxyMvx0/RJ
         Uf5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496784; x=1798101584;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XTVEp3k7zC7lq1NHo1ktrl07AORi4/fe78vZp89DMTs=;
        b=oMJyQ6/QtC/+pHuTg3UVV0CQyTlMxE54sHXSwT2A1mfY6z1bbYvDIU5v9b4YWR3mxO
         EkcskUHbTTwXRc1mcKogwYeYl/m2cbVrXPUfyHNSBjRIu/htKcNXJXSs35fXB5Z/xxaM
         C3ObFzrK8+F2ss6NyuQBxpNLSJ7CiYdLL0MTVSU6dm6DZQneh1T5JoVDksSP1gYEAyct
         ARP/0R+0X7hvzvQMC0fO9mrVSFIbh243eQYoz585bw8IZTPaJJuhjC3Jx/bV3TipAID9
         0JfCMnlOjbBp8v8m7nGFxx/1AfSDcsRj3kXOY00N73gxlY0GKDl/4/sjjl10Nkdcmh99
         gk6g==
X-Forwarded-Encrypted: i=1; AL+hErFCUmou+eVUYpU+TJI34EVEGCV+KQ2aiSWYGFyD35vp781iOvrAOTQcxZgvUKSmDyC9N5Gabfk0/LzvH5d6g96sdw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH42oqd/vl5M95rpM5minQuLyw+SILYwOvWSwPX3gUAZjV+EAxt
	USqEeDsxaPSP3y6gb5VEwYPO9xj+oqhL9i4srcuzefebomcjMiD1mscK17qeu103a2Q=
X-Gm-Gg: AZFdTZcJ1sMekjdu3zQqCOonD6kcfsUiG8L7xHgpaTHgy069UfDpV2bbW0ndviAtMlx
	JCP18qEwfNy1FFp/5l2UhQb8LzmFg+c6ncWOxnwMWtitXYUw2CHC7KAqsBVlSt17qfwnEVZfxHZ
	hcZuh1FSuIRBQ3gjIX9kHTT+p7c44xlzo7pCEg2dgV6sgJ7bH4KbLIHP/UC6Re21dlFmqwH/1A0
	6BPo1ZmbEs5YnPALyIvM+ZZyF3LfnBskwU8oK0bRr20pzRQBcOJ6yGT5ewnNujz7lRlpzshAAD7
	Ld038PgLfhKRuSC4HpsxgtHGMojU6GtP8BrpegSTAkivEHC5/Mnw0pme2mAE5VBoTghflxloW7A
	MJU18uCNJ4Gn8FAYpr+iQZMKrolJ1+V0F+4kQWG2+yITol4JABbkL6RunDrv53GogvocMfmggan
	EQ33P0gbC9vCXRbLwzOTzS/Q86nMVSucYGxPTIlezxspzZ7ZEfoYIMsHXb/RP1lO52TyJWqBU2a
	Vhca0PJ5kFw74fi75/B8wSwq5vFMDulNjR4OtjgJ47VA3/NA55BgpAlTLDdBS+O4W2B+effyLEo
	zi12Wz0oNtVXquVHGwCz1f8A42g4VTErF6jk4Zol0O8zkfAX+4IGhb587ODEKsX2Zw9XOIHX57/
	Wqz63cyWGnNYaDU1+3jDsOxJMCiyPWg==
X-Received: by 2002:a05:600c:4e54:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bd9e0bbae2mr18213825e9.16.1797496783385;
        Thu, 17 Dec 2026 00:39:43 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93496beasm73472345e9.5.2026.12.17.00.39.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:39:42 -0800 (PST)
Message-ID: <4a019e11-3a72-4af7-b94e-9569b87afc90@linaro.org>
Date: Thu, 17 Dec 2026 09:39:40 +0100
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 01/11] drm/bridge: anx6345: set the panel orientation
 on the connector
To: dmitry.baryshkov@oss.qualcomm.com, Andrzej Hajda
 <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>,
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>,
 Yannick Fertre <yannick.fertre@foss.st.com>,
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Philippe Cornu <philippe.cornu@foss.st.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>,
 =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>,
 Purism Kernel Team <kernel@puri.sm>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev,
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-1-10f900a0d5c8@oss.qualcomm.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261216-drm-panel-orientation-v2-1-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 15:47, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The panel is used directly, without the panel bridge, so nothing sets
> its orientation on the connector apart from the workaround in the
> get_modes() of some panel drivers, which runs too late.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/bridge/analogix/analogix-anx6345.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> index 0cff9ff0265a..9baa1c446f59 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> @@ -525,6 +525,13 @@ static int anx6345_bridge_attach(struct drm_bridge *bridge,
>   
>   	anx6345->connector.polled = DRM_CONNECTOR_POLL_HPD;
>   
> +	err = drm_connector_set_orientation_from_panel(&anx6345->connector,
> +						       anx6345->panel);
> +	if (err) {
> +		DRM_ERROR("Failed to set panel orientation: %d\n", err);
> +		goto connector_cleanup;
> +	}
> +
>   	err = drm_connector_attach_encoder(&anx6345->connector,
>   					   encoder);
>   	if (err) {
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
