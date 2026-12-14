Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276362;
	b=shfZnRcQAbyC2pUAr2q0mRLRQ5gOvQ1Bx3az8EPuOGLWoOo+vtihD8b9xOVyJrB0vvPs
	 qYth5Oye3/PyevEeIIlvou4Z0iEnFZA0E2sClRxxjLvj2rpIm4ekAgkuyBu/SxakMnDO/
	 3rmhOHuT5aQK9RE3xGLsEOX+CeDdojtoWcx90yhK8Y40lZ9Y87t1IXdDsjuGJ0LdReIVI
	 rcBYOHsaJIZ7GaATnqhNiJlQqMeCIysVWZl0YiL71qGo8qF/UwP2AXHIwl8tqq7lk3COP
	 WgUf0TM6qfQdQwub6RkSjbdabdRCmTJpAtq6JWs0qQi4swCiQNCHOTyl+YSHxMcbI3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nFblm2j+Kx4auxWONWnfVn9N+wpd1UA6eG2Ab9bzvl8=;
	b=dbXAsG4jIDtgTSaOOpy4NU1XgNmyucC3CMIjewXAECROEbZ5RaQNilWZOud9agO1jOV8
	 YhmNsZt092emi2ksL+CaNcztKja53E4ZaVt87q/tCLg/dIoZpN86BW02bUBUzWgE6ZNjn
	 R8yH4XRCvtBdXKnEXWmCU4ML7DTYXkPeT+lFe0mDA69//DF+bLjU+8YxmKvvfZecbg+Zk
	 HPpLJRSD6BZAJejRIH0LUQ9ot6I4nPf8gWVqk6clEdCPXYQyvW2a47FZP1brxdNL2hg9f
	 IP50xR8Y1YybMOSY2Pjk5TIIauUlViAvONlKg8mP5YSbPucKKCTh7RKhdHvOXzlMNCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ebcsUWW9;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0084606A32D
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 19:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0084606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ebcsUWW9
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c525b413cceso574656666b.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 11:26:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797276360; x=1797881160; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFblm2j+Kx4auxWONWnfVn9N+wpd1UA6eG2Ab9bzvl8=;
        b=ebcsUWW9r/1H7ewHBTbk4IXjYTN9Ir9xj8LdrPX2T+uYgOzAW5UOAPXLWY4kNOo+Ua
         GFPfEuKzL60nqA/KJyhUscZubNsQY8EVjdfnoWsGVNcPY6GMFcIxBOaQ1+D6YbBncAy5
         OI+CGH25aTv++WwqypeP8Fo+olc4gp4rCtbU8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276360; x=1797881160;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nFblm2j+Kx4auxWONWnfVn9N+wpd1UA6eG2Ab9bzvl8=;
        b=e7frGwi/JViLx3bOAlbnIBNgUYGyZ3PdUUi7ZL0MplxGpYAoQ73wiw6uUrmv+Qf6uk
         ukV2acxE5Uq+S/5w9uskmDP5q0dOkHfoDYTd2P/SrCu/b9F+1snqmmPjl30KEH5JkHrZ
         dCndpt4MhJtYmAVx5tZ7RVjA9mzD82s2f/qX0plBoa85DI7atEPkN9dr0Gp/ERDOYFI7
         U0HMDEaN8ZBG+XMp2lpnhfRiZeHL9qydFh1UAIkLvsvqdX7/wxTWaKN2z2kV8/O1Cl4Q
         LFmAy6dLARaNiNdZAY/qjtmVhgTs0YGV6s8uQbnJOS5XodlvejRPG+u2CWZ5H6TzU0Bz
         fZCQ==
X-Forwarded-Encrypted: i=1; AL+hErH8hBPPReuhkq1Q1vrjycf+QgORkEB2bBw6rov7RNhe9Oi8OB4Je5b5jcfMQfzKqhDda4JyDI5EGFC4mQuVULNqSQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEAyFjAdpPbWQBLghK1xQ0VxyJ/OCUOJi7U2fXGjYqlTVOYsuDh
	nUtWhYd/WSsI249cak31v/wkutUPThc73KXbJJC+/n1YgLyVIPv4/NzIl2dY293H9UGgJ8gGIDM
	WxAlzOfJZ
X-Gm-Gg: AZFdTZdOdmWvHsFFH/oaiKTi9HVWYe94FZTXWtvZPe8L+7U90PZJ3wktfG4ylsP4fpj
	8S2B2lLmiVKj3IVrm3Ww2qSm6Wh5ylJKORX87VguWhAvO/LWDtCxZGebs+cjQ2XtQ2Dge0dEqVV
	trDk/oAUSRJwhK5uxsZC3zGrgEzRYDnvM7r0h+hSQuPS+uQIeGLTP767OQ9AUq3xCNCl35i0GWT
	cmnLUP7kAU0jEX4BXX8ZA5n3f/UM+xepe8EPZPKQ3SWwJc2fl1bx24NigrZrrBfrtPbrE9FrK12
	Jyl3ulNC5TxJkLJA86D/JjmvjB/EWplhj2yja67u4n8H6i062ysrfHL439zBIwAlqjuYsMmCrFY
	YsQUpN56NQHGjpPJiBQAHogoybShivRjA29DAn4TJKMGtNo4jHIjWLHuZ5Fwe064EOTBixmOVLa
	5vsOsnR8Ub3zLyKHUi3A72Lnfd0XUQ7K/6JnwEQ0fbcTG/E00zgg55nsutkPunOjcPpGpJ3sbsN
	idj4Q8Y73d2K5QH3KCy/SVuM0Df1PIoxpvHVFav9z2hbndIa4K7EBfUDK5Hyqf/oubxB3o86Lkv
	T+KlYX6PefwXF1MNxgTQNgdUZqvpEYvbdnxHC2D7tDerxPVH0yO7nJDio7VcZZYBRmxDACXV2Nn
	gHZna8hnf3Lv22Tg=
X-Received: by 2002:a17:907:659f:b0:c29:f5d8:9c82 with SMTP id a640c23a62f3a-c564b36dd63mr633566b.49.1797276360386;
        Mon, 14 Dec 2026 11:26:00 -0800 (PST)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com. [209.85.128.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601789352sm214443366b.28.2026.12.14.11.25.57
        for <linux-samsung-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:25:59 -0800 (PST)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so9333665e9.2
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 11:25:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGhopexAX2+LaK0Jg7xEHijkBdXS6HWKWshI3RLJP1tYh/AhnAW4Gvmz8BaOrKstQuGriv+15FHsJgG2SEN28svNA==@vger.kernel.org
X-Received: by 2002:a05:600c:4704:b0:4bb:e306:b046 with SMTP id
 5b1f17b1804b1-4bc34d696f7mr150957895e9.27.1797276356627; Mon, 14 Dec 2026
 11:25:56 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid> <84b1f79e-b57a-4ed0-aea5-54b678da4032@linaro.org>
In-Reply-To: <84b1f79e-b57a-4ed0-aea5-54b678da4032@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 11:25:45 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WMaJm+brn6XhR_EdfJ_6YKDVrBchmOJmHei0Gv54eOqQ@mail.gmail.com>
X-Gm-Features: Aa3M54rQjrjpWkfCgMy4ggdRXfGH71_co82Yu8GYrUptY0DvI4MscxiON-aGNFE
Message-ID: <CAD=FV=WMaJm+brn6XhR_EdfJ_6YKDVrBchmOJmHei0Gv54eOqQ@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] mailbox: goog-mba: Introduce the goog-mba mailbox driver
To: Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Joonwon Kang <joonwonkang@google.com>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Brian Norris <briannorris@chromium.org>, Peter Griffin <peter.griffin@linaro.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Kees Cook <kees@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	Juan Yescas <jyescas@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Tudor,

On Fri, Dec 11, 2026 at 8:29 AM Tudor Ambarus <tudor.ambarus@linaro.org> wrote:
>
> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
>
> A few comments below, none blocking.
>
> > +static int goog_mba_rxq_send_data(struct mbox_chan *chan, void *msg)
> > +{
> > + struct goog_mbox_info *goog_mbox = chan->con_priv;
> > +
> > + dev_err_ratelimited(goog_mbox->mba->dev,
> > +    "%pfwP: Cannot TX on RX-only queued mailbox\n",
> > +    goog_mbox->mbox.fwnode);
> > + return -EINVAL;
>
> maybe -EOPNOTSUPP?

Makes sense, switched to `-EOPNOTSUPP` in v5.


> Either way the client never sees it: msg_submit() treats every
> send_data() error as "retry later", so a refused message stays at the
> head of the channel's queue, no tx_done() is called, and a blocking
> mbox_send_message() only returns -ETIME after the timeout.
>
> I think the core should fail messages the controller can never send:
> keep retrying -EBUSY, plus -EAGAIN and -ENOSPC which some controllers
> use for a full queue, but drop the message on any other error, report
> the error through tx_done() and a blocking mbox_send_message(), and go
> on with the next queued message. I can send a patch if that sounds
> useful.

Yes, that sounds useful. Right now a permanent error from `send_data()`
silently stalls the channel (blocking sends just hit `-ETIME`, and
non-blocking sends get no completion at all), so failing non-transient
errors back to the client and moving on would be much cleaner.


> > + /* Start with all interrupts disabled and cleared */
> > + writel(0x0, goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_CONFIG);
> > + writel(GOOG_MBA_CLIENT_IRQ_STATUS_MSG_INT | GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT,
> > +       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS);
> Sashiko flagged this on v3 and again on v4 (part 4 of
> https://sashiko.dev/#/patchset/20261211025619.3129204-1-dianders@chromium.org):
> the startup ops deliberately don't clear MSG_INT so pending RX messages
> aren't lost, but probe does, acking a message the remote posted before
> probe without reading it. Clear only ACK_INT here?

Right, clearing `MSG_INT` here was defeating the startup logic for any
message posted before probe. Changed `goog_mba_mbox_init()` in v5 to
clear only `GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT` (interrupts stay
disabled in `CLIENT_IRQ_CONFIG` and via `IRQF_NO_AUTOEN`, and TX queue
mode keeps `MSG_INT` masked in both hardware and software).

Odd that I never got the Sashiko review in my email. Maybe Jassi has
it turned off for the mailbox subsystem? Thanks for pointing me at it!


> > diff --git a/include/linux/mailbox/goog-mba-message.h b/include/linux/mailbox/goog-mba-message.h
>
> > + * 2. Queued RX mode (google,rx-queue-payload-words):
> > + *    Exposes a single receive-only channel backed by a hardware circular queue
> > + *    of fixed-size slots. TX is not supported (send_data() returns -EINVAL).
> cut
>
> > + *  completion before sending regular messages; violating either ordering
> > + *  requirement triggers a one-time kernel warning and returns -EBUSY
> > + *  from send_data(). Setting @init on a non-queued mailbox is rejected
> > + *  by send_data() with -EINVAL.
> The comments might let the reader think that the core does something with
> the failed, but it's not the case as per my goog_mba_rxq_send_data()
> comment.
>
> Maybe add a short paragraph on the overview and refer to it from both places,
> e.g:
>  * Refused messages: a message the driver cannot accept (TX on an RX queue,
>  * @init misuse, wrong payload size) is a client bug. The refusal is not
>  * reported through mbox_send_message() or tx_done(): the mailbox core keeps
>  * the message queued on the channel and may still transmit it later.

Added a "Refused messages" paragraph to the file overview in
`goog-mba-message.h` for v5 and pointed both places at it.

Thanks for all the thorough reviews and the R-b!

-Doug
