Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414D5606A692
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 19:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bvS/jApU;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pX+Jq38k
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0E6DA86118;
	Thu,  3 Dec 2026 19:26:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gJP7Tiik3a7t; Thu,  3 Dec 2026 19:26:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2830F8610D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796326006;
	b=J7QQ+3TIgOmqLZsT40VMtX/otx5FndBTsgDWuEXqKsmw1wAaMAIjcCM2F/OtL+497bWt
	 zA0JO3UuVnTDpbby/ml4kxmE07B5IAxFAciHMpuWHb7xWvR12lqLzkanmQ26LDt86P959
	 WyRn1AVxau5xYhIPtCYwk7G+gx92IYG5JyvgfVPsPEf9xgaGRN95e2+4o4ZZAIy2hfWwn
	 U4xYErGleOFKR3I/EPIo1tpmFNz2LMANQoj1cKZXBk/xmIrKztv9Qe8HPQ+2AqFe6T7s6
	 1nf4Z2BX7Dq4T6PHpsNnhWmnMfvNxM8fxq3jRfiLS5cmtSncBBLxcPy/LkOodSmkSzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796326006;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=GAjbmDnOg4lSWb1AmTljd32AcuQN7+6P/78y5yEjqyU=;
	b=dl/JVpQG4q+TwLhxmvLWyP8eOS3pqWZpVYgCVn2IsisNadVP6vlkFXTNcBgxacfmcYPx
	 ePDxSBrLyHo4oYMjgsduRyFsl/Pa99CKbEgBHBY4hQ3YwJTzd+2djTO0KOabloGylM7/q
	 i6I3uawoBex9heww73wnHNJuq0WFQf5olBnYQRGJb0T9Z7IqYv5O9mEqMgMDmPWOat7wY
	 0hm04zmUnaghiIu4jjvaIh1+IPfNTHjqeYZGDiHEpBmKTgDfPQ1tI0J6RiaUpud0/GL/v
	 wi3NNMOjJmwFvErlvK6xC8F7ZMnEw7VuO/uYdbKJrHheDtbMaMk2bj3Xb3L9RngfMKQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796326006;
	bh=GAjbmDnOg4lSWb1AmTljd32AcuQN7+6P/78y5yEjqyU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bvS/jApU2kcEjKwDtux60FvsW0f+OmjSd8D5n19bs8KSNXRD7Q/YFAfXlrV/BzGmb
	 VWTQzOzu3Q3kfgxQJU543DuhEUl+SI+FQSdLJr4GigOLg402evGE+DUNAyB0XPOLUu
	 pWQmC9RC3mSbUyaAufkT6tOWayANaLjrq+J3iP9POrI+ZHDrXixR7oA9LotQBURCXs
	 HW1naQZbxhChmMqp5bkLBBRpzRHaWOf+zSvcKji+37fE1L7GLhJgf5iqvJhjp/9wu7
	 w5bfvSBGpJxDJy4mk6L0DYQFtnHDij75Sa7o5v6Cm/GrBTBlvcDKVLVwVlEA0MM3B/
	 FyKeQMQen2TfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2830F8610D;
	Thu,  3 Dec 2026 19:26:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 267C42C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 19:26:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 182BC400E7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 19:26:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V2HiV4OO1KgF for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 19:26:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 119E1400BA
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=pX+Jq38k
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 119E1400BA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 19:26:43 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so1050185e9.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 11:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796326001; x=1796930801;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=GAjbmDnOg4lSWb1AmTljd32AcuQN7+6P/78y5yEjqyU=;
 b=pX+Jq38kbhMGoxz5F01B50Kx8A6sXuy2F2/qgAx203m/5zQ6iMTo/NBxj4sGBES3QU
 AVBa91/DZ+pJ9tzY6Wpeg7QXIGb32AW453eJMTfPEAq2OzJD3k47Q4ycjpUQbA9gE2Ur
 WM+22YpBiPTg6DlyGK8JW9+niXkPfd9Qdj+JiNvP+DfCl3UnfnePuYS1P0jX0jYro1sX
 7aGR6O7KadaU3r76z3iQH3JGNXrfbxR4+pOQFlNaBW1t66Ov0BL4TSbjSHLxSYUsMhS7
 POf9XGt90Taxru5RWsuQVCEMdnj1OTBl1YEWBhrAO/g/KmjIj2lv6GAKQPszeQwCEZzD
 IkSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796326001; x=1796930801;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GAjbmDnOg4lSWb1AmTljd32AcuQN7+6P/78y5yEjqyU=;
 b=fTObwtKE0aU9tpPPbyZJwTB5hH/tyq4LFMQASxjreNjzhlTgbRB8AyUaCebWT5rXSI
 81kdqew3BnXJgsxKmQ7/TLuPUiCWOx85cEYDsKjft10LqdEWsv+ulG8d6rEPyGl+0hpV
 n4bJv6D5RFz/QYOg5XF92hnErW8CXlnQBCs1Y/3HmkDw5bqqlN///81aYgio+excuVKs
 Km9ASwNRcabFyOsTQOKRKGpbaPPVhpBwpGfCJe2cojTvnjKrY4vjifaNXP6AbJ44GIKM
 /o35ccocz8zTqFPSBJrGoWQqCvbxUf+lBqE7ZpxE8TjWSzAfAFATz7UmLWoK8GC3x0iv
 sQ2w==
X-Gm-Message-State: APuU4Z+42Od0wKJ3kpnhBFodurOgJoSxsF5R51q17nIcd4tCaB/3PJJm
 QL7ddyvBOgS3nWlwJytFzZUdg4aDa5EbZEC7m0knviCe5VBwW//XGQtV2H+KG64Vm0I=
X-Gm-Gg: AZFdTZddOFmqVp4nGKgM4dnP/LjB7cULwZD5rbwfdEbrn4Hrq1B6iNgTevCFnsDGvcN
 +psY5EStA7zlhjqzsbW30qKL0bfoArw1wLbSDKlAdXK7u3/mIWIbiY15+9nkko1fnjGiy98zdiD
 nTJOMpkZtJtnNdZYgbjKwRcItojaMlgBSpR2kCj+KR9v3KE5hUR7sczZLyrJrGSKyrhh/zm7/Ah
 rrGK+s6/okhz9ao+Uo/46JO36gN9fR1Gy+MoaCtp4mGmY/cJ19IJUUIR9a9l4dtLAGZYpmkdkQy
 NT/x9GB2h8Lm0ld0UH2Nep6lOQRfycDXexl7wQadm+umw3GmHII1BjKL3EbTdINv4OQzy4XKlwy
 Dl+6IR87/hBxXueEG8HsLpTN4+MryDmvOkPY74IvFa3m52hMviLnXcxK76rRA2IYBXMe6nFWUIs
 LSLefLBgpw5RzQ8nVaFHZYFZlA8cb1IoKTHMEtvbPa2+hGyLr7KjRTnBueAnaXwiuAYVlN2g+q5
 xnrRwlFWIL6jXBGhT9VwcAN1GlqgDLiqphRzh1oCQTdtOEsKfSeg1Pi6k/5HuCQJELodADQmjD9
 KZ3FYF5qOgeMNvdsbrEp1xM5XA55v3Rl
X-Received: by 2002:a05:600c:8b11:b0:4bb:e306:b046 with SMTP id
 5b1f17b1804b1-4bbe306b2demr49531345e9.27.1796326001412; 
 Thu, 03 Dec 2026 11:26:41 -0800 (PST)
Received: from [10.60.1.119] ([212.133.41.29])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe005543esm109928555e9.5.2026.12.03.11.26.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 11:26:40 -0800 (PST)
Message-ID: <329680f8-7ffa-472d-ad96-573ca80b96f8@baylibre.com>
Date: Thu, 3 Dec 2026 20:26:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/11] env: flash: Add env erase and enable it on R-Car
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>, Johan Jonker
 <jbx6244@gmail.com>, Simon Glass <sjg@chromium.org>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
References: <20261125-clegoffic-env-flash-erase-v2-0-8d31a33a54d2@baylibre.com>
 <20261203191359.GB3176972@bill-the-cat>
Content-Language: en-US, fr
From: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Autocrypt: addr=clegoffic@baylibre.com; keydata=
 xjMEafx9bxYJKwYBBAHaRw8BAQdAtc85GIwDXLz0rh9thWXC80Lji0otVDVncXT4qaS4j1fN
 K0Nsw6ltZW50IExlIEdvZmZpYyA8Y2xlZ29mZmljQGJheWxpYnJlLmNvbT7ClgQTFgoAPhYh
 BJjMiHuM4ZUwFqUPr36EW4KtCh6TBQJp/H1vAhsDBQkJZgGABQsJCAcCBhUKCQgLAgQWAgMB
 Ah4BAheAAAoJEH6EW4KtCh6Tt+sA/jVC35rY1npFlOy7YnncTdrID8Qf855JA78IzXgvzpGp
 AP9FkuuT80m66PP3DvgYX9kVnG17mSDKO0+v2W18v6ZgCM44BGn8fW8SCisGAQQBl1UBBQEB
 B0DMwF4u//aQyzsFlO8rPJ/cqsAuPH80IeIA3HOEo5mlVgMBCAfCfgQYFgoAJhYhBJjMiHuM
 4ZUwFqUPr36EW4KtCh6TBQJp/H1vAhsMBQkJZgGAAAoJEH6EW4KtCh6TdSgBAMDS0MiWCivt
 LjzZc9bs+P/xdXywUjDKq3lpQGJ6vZ0GAP9vI6DnN7vwVK6jt6/+0aBGkog5Ura9+WwRFEdM
 vLfPDQ==
In-Reply-To: <20261203191359.GB3176972@bill-the-cat>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

On 12/3/26 8:13 PM, Tom Rini wrote:
> This seems fine, thanks. Did you put this through CI? That's important
> for such a widespread change.
> https://docs.u-boot-project.org/en/latest/develop/ci_testing.html

Thanks ! No I didn't know about it.
I'll try that and will keep you updated.

Best regards,
Clément 

