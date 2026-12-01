Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128656;
	b=s/md3ZR10iOyvy2mbgmGydpKyLpXerTc6M9wgsOZB9JRm3IPL2vizcfjF2rJGOgReyUE
	 JURXMp/8N0dmfNl/dqIBHL8gQi5lmvyJ/ZJ5d/g1+TVz5O+TFLgwKblsTxYRe4JKJdtbj
	 v/J66tY77Dqst2KXAkyNyCIvqiWYaSpeMoj2pg4opDpyQp0Nd1iIDSdfCRnHgHAWEkAM0
	 /ePnX2qAnrgiWZt2w1WkwwrxdJprc5PWXZw+edJ4NvFxvR9W9i22fx4LePEXglkeN5dsU
	 tNIoZosFpgHedEJC/CRflViMIZW0LolLKqjLasccsVA96qr9Mc+uettDNc4QTizJE4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128656;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=owQhpduaVZp7G1YRzN+ge8Kzkf1uYNZp5Wf8ryHyYjY=;
	b=HpE7QUw708cbg3J+aPe1cydqh1T51H2+NxN5tAA4B3cwsYlTQA2UEmITDDeS+cQ2qzDZ
	 mg0El9BKm0zPPJhE7ZCOCdqnDB0oE8SKl+hveStP03EwAnxG70pnpaljMAGUVjappcnvP
	 UqYxg0qGPq6w/iArHUed96rCmtp4YFfDVcjsbJge5eaEeBKBFwYwwanRzSoKFM5RfG8sq
	 7gi+dcWsoH3DlbwVz18MhLCYosQ9/cPH/rtmOOhLSFf/I0qchQsyQXnH+I3mqqWrRA0E2
	 8v1jUGHRmSTojqNFu0+3iUhRnt/HD2/SiMKBBc83WxOoAnY7I/2Te97UU4wUrY4ozNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AHX/PGYF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0E8606A320;
	Tue,  1 Dec 2026 12:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHX/PGYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE7F1F000C1;
	Tue,  1 Dec 2026 12:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128656;
	bh=owQhpduaVZp7G1YRzN+ge8Kzkf1uYNZp5Wf8ryHyYjY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AHX/PGYFtgS8GGSM11paNo5jNIn2hSjtCFRmD6lywvUOfPwuR8aBHknVBIBj01sFU
	 PdN6ujpiyxoGXkb2tdEUNykKI7YThLa4ZtNccXlwfSsQw69gyZ0tSAFEuzp6gW+W0r
	 iLpxi144VHEIMlvAhs7gvhZvc72cP8yxR+giU2xOwX42Vo2ZL6wKhDYAEMU4wqXklK
	 7Ily+6IXN8IeEsIZBqi4h+pJAYkerkv22m4KDIGUu3JNnLFYh7rV2J5IHXP1Jw6HRG
	 VITih3KlmIpI1pIizHSDdw0mrYOkG2PRfvPBXN1Tmhy8x0AQ2qPUHosak8zsC6S/bz
	 6XqJgHXe8isoQ==
Message-ID: <22c24d86-6909-432d-af8c-8fe7a5c10b60@kernel.org>
Date: Tue, 1 Dec 2026 13:37:32 +0100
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
Subject: Re: [PATCH] media: exynos4-is: fimc: Fix reading uninitialized plane
 sizes
To: Lin Huiyi <xinghui79@qq.com>, s.nawrocki@samsung.com
Cc: mchehab@kernel.org, krzk@kernel.org, peter.griffin@linaro.org,
 alim.akhtar@samsung.com, linux-media@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
References: <tencent_3AEB0A8D1E5C4AA6AE465EFAB4B504E4D606@qq.com>
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <tencent_3AEB0A8D1E5C4AA6AE465EFAB4B504E4D606@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/11/2026 17:54, Lin Huiyi wrote:
> fimc_get_sensor_frame_desc() pre-fills the media bus frame descriptor
> entries from plane_fmt[].sizeimage before invoking the sensor subdev
> operation. The only call site that sets the frame description
> (__video_try_or_set_format(), try=true) passes a properly initialized
> array, but fimc_pipeline_validate() passes a plain uninitialized stack
> array and only wants to query the sensor with get_frame_desc(). The
> pre-fill thus reads uninitialized stack memory and passes it to the
> sensor driver.
> 
> Only fill the descriptor entries when the caller is going to set the
> frame description.
> 
> Signed-off-by: Lin Huiyi <xinghui79@qq.com>
> ---
>  .../media/platform/samsung/exynos4-is/fimc-capture.c   | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/samsung/exynos4-is/fimc-capture.c b/drivers/media/platform/samsung/exynos4-is/fimc-capture.c
> index 8d7e7b1905..ecfff86f9c 100644
> --- a/drivers/media/platform/samsung/exynos4-is/fimc-capture.c
> +++ b/drivers/media/platform/samsung/exynos4-is/fimc-capture.c
> @@ -858,8 +858,14 @@ static int fimc_get_sensor_frame_desc(struct v4l2_subdev *sensor,
>  	int i, ret;
>  	int pad;
>  
> -	for (i = 0; i < num_planes; i++)
> -		fd.entry[i].length = plane_fmt[i].sizeimage;
> +	/*
> +	 * Pre-fill the frame descriptor with the caller provided plane
> +	 * sizes. Callers which only query the sensor pass an uninitialized
> +	 * array here, so only do this when setting the frame description.
> +	 */
> +	if (try)
> +		for (i = 0; i < num_planes; i++)
> +			fd.entry[i].length = plane_fmt[i].sizeimage;
>  
>  	pad = sensor->entity.num_pads - 1;
>  	if (try)

I'm not sure this code is right, and it may have been wrong in the first place.

It calls set_frame_desc if try == true, but when called from fimc_cap_s_fmt_mplane()
the 'try' argument is false, and in that case fimc_get_sensor_frame_desc actually
calls get_frame_desc. That doesn't feel right.

I wonder if anyone from Samsung has a board to test with, since I think the current
code is just wrong. Not helped by poor naming.

I think that:

1) Make a fimc_set_sensor_frame_desc function that calls set_frame_desc, and the
   existing fimc_get_sensor_frame_desc just calls get_frame_desc. Both functions
   can drop the 'bool try'. For the 'set' variant initialize fd.entry[i].length
   as per your current patch.
2) Call the correct function elsewhere in the code.

Regards,

	Hans
