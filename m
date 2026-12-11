Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006583;
	b=ZEhFweryzk8N60XYNkRqIDZfsTa7k4hn3XZW6eJGRzC4SrWXqSQ9W5pDQRqfxotH5aK/
	 8OEhgmLB1+f3ZnwMESYu751kaRTKoutC/SXhtahS1KfMJ0DejvLtUjkXfAnWxXbJHEkVW
	 7YAr5oBEviEOGa49vAsjEa2RqGVr0ORp2rXaL0sJ6SiDqV/q0MOrioaVKFF9WeegNxhVR
	 LW42+ww/mdJtVFUI0nUJ2172pyxfoJ0JLsnJD0tMKclce4wnR28XUbXyZX9okgm2NgwBY
	 Yod3FCk4ATXxp0M15RtMmFqA7KcFsg1+F3c1PHXSG7NGWeBCbUgJ0a9mdvZjS1X8kQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+blxTaKbmTxdHg3FaltMf296XX54d03qD/42Yw7HdRw=;
	b=O1LDYBbtmaHbMeGSJmusmMoLhRAavMCDNTGmiWhvXK9CcVFg1M9uH5ozRhQ1wn7G8uek
	 BXF7pskPkNLjDaM3EdkIXqJTnbem1CZCZsAJGHH3GUkwD4Oj496PGitFXJ0juokHW6cm+
	 PHRvIez9ldSy37nJRcEvQwchj1fxeZivFHSbsfOfjtKZ8urpZs5XFeC6pEvHEbiV5JLr8
	 UfnUZcEfGfw8USuWhOVCV1gKWvNIh1dtq+foRvBhPZLoI4OgEIckau1xia5kkVS+zpQ/p
	 7kouFhU9qdfEndWDDD/emf6lz5RMSiGTVmjz+yGLStVf7WKgIH0syGD6awP837ebstw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cTyh4wef;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B8F606A31D
	for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 16:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cTyh4wef
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so11294135e9.1
        for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 08:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797006581; x=1797611381; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+blxTaKbmTxdHg3FaltMf296XX54d03qD/42Yw7HdRw=;
        b=cTyh4wef3/+9IOilXmFqfrYaUMTdkRa/5CNaU4J0psqZ9+uHAbFE4gxwMJDsCnJlWp
         +5Jk1nvhmXri/t7MXtYYKLIofETb+VbttAlHc+iBJIZ+YJTEx7b9ehUV2lDCQ4hLBIhQ
         Ajci0l3P2lvJlYWwV44OZD5sIk1TKClblPMBSmKLx4yybR/5wmQwatXBmSsIjZ+w358M
         ENau1ABgQB68IklwPHG+brerFAoF/Afil96VaRUAj36RMa6odZbTkDh+x4rBLQtsfIv7
         O1fhp2VPfHdZNdn/qkRHQvELQqtxWYPZ49lVhVim4RjpYXOVA3MWVDKauf5klTaG99kQ
         04+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006581; x=1797611381;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+blxTaKbmTxdHg3FaltMf296XX54d03qD/42Yw7HdRw=;
        b=smN8WIRaQ2xXGZXS4CWgNPp0qIvF5OmasGFYNnVD0bnpKioGpzoDV1VVRN02ulZJ2Q
         y8EnEeGQsuRMfX4UFc/uv9TqYbv+xYgz0kXR1UKQB4KfV5jDi3qt8c3Hi1ZSG5eBIyeY
         Zq1nblTGri8sU6kV73z9IoPQy6eDu8LqJKePiajAaFXGrSlYgdX5dfIIHkQ1Je9hJWFA
         0KwCRg5lTF+jxYRC0mxG0gnsDSzhiO+BMEKzvNd4VRGNyZU96z2Q5AE4xlbzARfSsrT9
         KJnDw0aUqVA/tg2jsFHzNqBcQznetsEcjQBa1m2VPK9C3aWR4XXzfH31sSSK51/gXCRo
         JN2w==
X-Forwarded-Encrypted: i=1; AL+hErGpYGfvcYX3tefmyW2kH+buu1K0unGgFYtdcvSXioE/x2YUlk7CDymM21rlNLpDPm6Aa1rYSR7WnzAZEG+HdXaeCA==@vger.kernel.org
X-Gm-Message-State: APuU4Z89NN/mznOU0SKB3NIVsjfgkIDWAQXGy3/XTUYU0XBPE4DsgRX9
	JxBI9NSmvk/s6JuHL8iTtS4BtczOF+KwfjdXDDY2vzuzFGk2qSMGwZx155DWaPwNiEE=
X-Gm-Gg: AZFdTZehTSzAqGeEzPX3juY3goUGxFDBue3xqcKZSml5zNGujyab7auuSDvvujbWVWL
	1n1aXELkZ7FiXor7N5t4/BXhXTEHtCLFOc8soOmrveDBhDFEnlhofbKJeQPWpvFsDY32pUdxG6Q
	BMMK6IC3mPu8n5E9BoqZ5BnYzEtykzaT+BduvB/pqpflNghofmp4lywO57CqViV0iIWGEeMYC1f
	puxrDbc7dyuPekCUhQwXwCY99Ja9R155Rb4a+XF4zGtyU9+2pLeA4AX1MsDJIrmtRhPBN48zY/o
	YQDFMYHaizLt9ZUPbkCvx8qshhrfFmjysvbCnJ1N9YvpNk0VLmBlTZ4KImt203ofRBo9N1NHdii
	4u/Ghy5Lv0ZKWGC5vsTs84nBbNnUzNlNNU75OmqOhjARvhNMPqv1aNPLvnsKJkPfmK9I3ztAuY+
	6eNCHU0cRANLAfGVyoEwJRJtaf+CcOK9OIoTDAUcZj5f8rcOrttk3OARnaia1JAV5eBRM42AELb
	/LtbKl2XAUO2Ek+f/bFaniOQiC2Cpw8up6/5IMmMxP8ybEmH/1EacOsc8Ts8t8Sq4k+TGtCC5xz
	CKfAJlWHnxyYwFYrbGQDaQcUlSaPRLNJodz08Q==
X-Received: by 2002:a05:600c:6995:b0:4bb:d46d:a400 with SMTP id 5b1f17b1804b1-4bc27a47310mr64536645e9.25.1797006581309;
        Fri, 11 Dec 2026 08:29:41 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bd2esm7108966f8f.47.2026.12.11.08.29.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:29:40 -0800 (PST)
Message-ID: <84b1f79e-b57a-4ed0-aea5-54b678da4032@linaro.org>
Date: Fri, 11 Dec 2026 18:29:39 +0200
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
Subject: Re: [PATCH v4 4/4] mailbox: goog-mba: Introduce the goog-mba mailbox
 driver
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Joonwon Kang <joonwonkang@google.com>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Brian Norris <briannorris@chromium.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, Kees Cook <kees@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 Juan Yescas <jyescas@google.com>
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261210185604.v4.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi, Douglas,

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

A few comments below, none blocking.

> +/**
> + * goog_mba_rxq_send_data() - Mailbox send_data op for RX queue mode.
> + * @chan: The Linux mbox_chan structure associated with the mailbox.
> + * @msg: Unused; TX is not supported on RX-only queued mailboxes.
> + *
> + * Return: Always -EINVAL.
> + */
> +static int goog_mba_rxq_send_data(struct mbox_chan *chan, void *msg)
> +{
> +	struct goog_mbox_info *goog_mbox = chan->con_priv;
> +
> +	dev_err_ratelimited(goog_mbox->mba->dev,
> +			    "%pfwP: Cannot TX on RX-only queued mailbox\n",
> +			    goog_mbox->mbox.fwnode);
> +	return -EINVAL;

maybe -EOPNOTSUPP?

Either way the client never sees it: msg_submit() treats every
send_data() error as "retry later", so a refused message stays at the
head of the channel's queue, no tx_done() is called, and a blocking
mbox_send_message() only returns -ETIME after the timeout.

I think the core should fail messages the controller can never send:
keep retrying -EBUSY, plus -EAGAIN and -ENOSPC which some controllers
use for a full queue, but drop the message on any other error, report
the error through tx_done() and a blocking mbox_send_message(), and go
on with the next queued message. I can send a patch if that sounds
useful.

cut

> +	/* Start with all interrupts disabled and cleared */
> +	writel(0x0, goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_CONFIG);
> +	writel(GOOG_MBA_CLIENT_IRQ_STATUS_MSG_INT | GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT,
> +	       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS);
Sashiko flagged this on v3 and again on v4 (part 4 of
https://sashiko.dev/#/patchset/20261211025619.3129204-1-dianders@chromium.org):
the startup ops deliberately don't clear MSG_INT so pending RX messages
aren't lost, but probe does, acking a message the remote posted before
probe without reading it. Clear only ACK_INT here?

> diff --git a/include/linux/mailbox/goog-mba-message.h b/include/linux/mailbox/goog-mba-message.h

> + * 2. Queued RX mode (google,rx-queue-payload-words):
> + *    Exposes a single receive-only channel backed by a hardware circular queue
> + *    of fixed-size slots. TX is not supported (send_data() returns -EINVAL).
cut

> + *	  completion before sending regular messages; violating either ordering
> + *	  requirement triggers a one-time kernel warning and returns -EBUSY
> + *	  from send_data(). Setting @init on a non-queued mailbox is rejected
> + *	  by send_data() with -EINVAL.
The comments might let the reader think that the core does something with
the failed, but it's not the case as per my goog_mba_rxq_send_data()
comment.

Maybe add a short paragraph on the overview and refer to it from both places,
e.g:
 * Refused messages: a message the driver cannot accept (TX on an RX queue,
 * @init misuse, wrong payload size) is a client bug. The refusal is not
 * reported through mbox_send_message() or tx_done(): the mailbox core keeps
 * the message queued on the channel and may still transmit it later.

Cheers,
ta

