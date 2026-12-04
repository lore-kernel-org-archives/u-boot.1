Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80530606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 14:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fko2X19h;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nWkznaDq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 562B661C46;
	Fri,  4 Dec 2026 14:31:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GzcQoBY93dkX; Fri,  4 Dec 2026 14:31:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9075B61CD9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796394700;
	b=Rsonfo1Wvy3INXf7qhRViN5TeKOMVXVAlIPURpqKPHwSopZGD0JPVsCZk1jbiVTUPn2t
	 oBkV3pho27nY0I9lQD1WNwX2Hqc5xQufLvKbLN3tEm6MMUlYRaT5T4+7O9hb038jLefYP
	 T/2JLagX+DvG9yE7JgseZyo907/HKDKCN83ctJYF5Bo8/XfOwsnkEuAI0F5ELzbcfrFWQ
	 09LsF63jzFYzS7QaWHXGcVTrtAYgf+cm307jofB5SGlZ1JhHzFeOdHL5fvnhhQPTVvYIt
	 UzuiYuox7HA5tV0nyWJPv8vT13hvGD5zbYrNSwQ4usRhw5nbquJFHfzbGCM8ZNl5t7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796394700;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=/4zpM2Sq9s9XLdUp7x0+tHyZJ2qMnODhEO050nt9kHE=;
	b=TBZyymqfB4RJ56tL+Clh2oVN607EdV+r+Gw+/JdWGw90kXSQAy19A0ts1VkSlprCzXLC
	 F8FwXWZqJBujeB9T75UeaY5hrwsUIAS7FJNolwhOfdQYitLSknbwDjxXBnU3JB3yLxBf5
	 OknY4nsF4GMKuyT6uQIX4HMwLZy13tjsUqNyvAuTBdLFdNQiMkBuLzbHotV5++eYdcTVN
	 EOU8jYEbcXRuj3omXyYv3Z+N5i7wSg96WRPpqzs+WUpjoq+wCDAbxNnooaJ5DnBXu0RZO
	 fsStHei96Su6MHrCXY6SZCoaQ3IcLGuAk1TOHAuG0xlVXQHuy22ur47PXyFEIAIzT7Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nWkznaDq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796394700;
	bh=/4zpM2Sq9s9XLdUp7x0+tHyZJ2qMnODhEO050nt9kHE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fko2X19hrcaMWVl9DeiJ6Q03xshpHyjTr9dsWaH6GS7u4mg73vaU3vUGB7T+RX7tl
	 212cwVtUb0SqoVgEKlCUzXb3EYpw7xDv4pyptDeKaWwqKmnWgvwQPFRWor1hNczrZ4
	 BS+y0lDaQ1PpjBLYa41wGV3BBZkmUhxegQ6uv+5fMcFd7oT/tP59sxJOgt42esZqFL
	 i3yUIHVY+44UsPBUFCDKYmLl/XExlALFL27kOWY9gk8mgxV1SNt1oDumSP4tjrvyxw
	 9o0i9oPtaHenIYUrPrU7GSC1CxWonmk0bkPfnMqcGMtWLplL/fEGQ6zOf90pPYSYnf
	 3UI0QCGI2GD/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9075B61CD9;
	Fri,  4 Dec 2026 14:31:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 986AD120
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7CDB261BF1
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oL0cF9DHIQr1 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 14:31:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3531661C6E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=nWkznaDq
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3531661C6E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:31 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so667807f8f.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 06:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796394689; x=1796999489;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/4zpM2Sq9s9XLdUp7x0+tHyZJ2qMnODhEO050nt9kHE=;
 b=nWkznaDqZzYKf4TG3DlIWDLnaOt3/ikvLbepdm+D/W5UKzDf+MBRLErros82NVQ+LO
 +ZTDRRyzuEVjeK/PumZxHPitmUkOzHHd6WFOL90e9gJUxHVHuPJ/fsBuDx7drZfjRKXJ
 /ITkPEFqm0Ca3egQc8gfLXRyHIRtvx7uPMWBC+mGYqoGBlckB2TO0LYs+ns6sA1DWit2
 ntQPvd9ujpP2l1o+/jhpUl/hYBaPOaYbW2wYzEKrIv4gaFj5t3SSJAART9r2cQSBq94C
 c6YiiK7eZqk+6t0cK1TqaEoVvshPMGLrfgnxwTpaLb/RrSvTVZz+VZ5N0m/EeiUWOHZ6
 D/sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394689; x=1796999489;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/4zpM2Sq9s9XLdUp7x0+tHyZJ2qMnODhEO050nt9kHE=;
 b=1ZyC+X2pr4/kehHvaGvCV3GF2tb0u8DoBzVqnFaahvU909ws2FikJ6oodUBQoPxH7z
 6yL0uCSD7vnkRtDzytqAeWCiGmGOmZzmox7mtgnqZQOz3GZiBW+wBBUVuPCLifgW0Cew
 Rm4qIfmGssxCUBxjt3BfRLovH/PgFYI04Vpetrk//vgstdVuQY8aqoACV0dH2VKWQ5fG
 emjsFFfsCD7EuTH5aCwk3/TyOb0a5GP0N8eh4cRwQX+6jvC18Epoav/bNbKu3In6S9TI
 ACZTe+fEpGqW1UyRb2hVWLcBJmKHdxS+MSa9NUdJkhRHYBOy9HIHekPXmGo823gpvLwF
 eO7A==
X-Forwarded-Encrypted: i=1;
 AL+hErHIFWYia3hrdg7sjaojToOqShFP8+d+JpfC3tftprg4Ww1bIcXp8mPH8kaAZS0wVGYbYNeMUos=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFpZPwvhT+ni2DeWOLQOA41NHRDIXQE4fT2VGeKUFD01UCk7Tuo
 CBDpjyPjMK+vzsNQFazej6fc1QL0FVaVGo/wvJoGm43W7/PXIgPnQf5c6Twrn2BAs+0=
X-Gm-Gg: AZFdTZdWDXZDjUWETR8vBen//t7hp7EvmwfV40hSbrX6TRKODkqHOyOPA16gVsO+GGD
 d9v5trmu28vIxIvztJeIBmuaVbOKFAmhZRHtLwXNCbDx3UFQ+Z0kweEQoFtu5xNvowrZD0mgqcj
 EZMiVMLSxW8UiHyTYQZboVp/L/lz43V/1/R+dqnmGtqboUwXDtS02//PCU8/EfsgCiEzIAWtmeM
 LaYrJSB/eRTPjv5RqiUqtSmrgxIR1VxTQ24W9qtDxaWOdcCkxCL7a4QiB6e0nrbnjXsR6EF1BP9
 fgn+qgPAd4tlqkJGLZf0GzoevnvjlGlmg4OZfSIPdvyvSRJeiv8ZHgAG3PJK8Q9IUGoUT8EjaVK
 VmNzTA7rvP3AgDp0rdma4ovF0sRFtmOvtn4en7QFNAzjUqRCBOL1vxQX4ElEaD651iTHLzO+CK+
 faFIMg0YS1vk7OnUrsKWNciMIM9GDXa1WPdpxsU7nWuM34h10hk67WzzY7RjZFc4DSUJHn2n5vk
 +Hi4jurAsk+mMXe6aWHSjs5ekiurEE3G01+IxmRRAebWLqLM4tOOMMTv0qCLV+Udt9p4ML2KjO7
 lO0MBptdMnqET+EQmcGo4pRD7a27fbAkknDNGBOJYwwCbM0m9Fw2KEjtD0rzHODglkNFD+bA
X-Received: by 2002:a05:6000:2401:b0:4b8:6c3e:95e9 with SMTP id
 ffacd0b85a97d-4d1e86123c5mr4364984f8f.28.1796394689437; 
 Fri, 04 Dec 2026 06:31:29 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad3a5sm7037333f8f.9.2026.12.04.06.31.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:31:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 06/11] net: fastboot: reply once per sequenced UDP
 request
From: Guillaume La Roque <glaroque@baylibre.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, Guillaume La Roque <glaroque@baylibre.com>, 
 Tom Rini <trini@konsulko.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-6-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
 <20261201-submit-lwip-fastboot-v1-v3-6-bcde28f6d2f2@gmail.com>
Date: Fri, 04 Dec 2026 15:31:18 +0100
Message-Id: <179639467890.4144025.4418024659742959118.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796394680; l=645;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=t6iG42EHacztm9GS+hKjMNCT/fom9+K3meluE4KWmhY=;
 b=zUm7wDy7ytjM7l+vVPS+VUA7pTNK44dGYbJsqT+uoDE21YH2/yS/lvp2SHudfJAqztUotjtdh
 6h8nS/zlCizD/nohH5r6Tf3UtnOcqdXUVOAtvji+Y6H0dJ5vNYAhsiE
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 14:32:47 -0700, James Hilliard <james.hilliard1@gmail.com> wrote:
> A Fastboot host waits for one reply to each request. Sending every INFO
> for getvar:all in response to one read advances the server sequence
> past the host. Losing a reply can then skip an entry or repeat a command.
> 
> Retain each sequenced reply for retransmission and advance the command
> only on the next host read. Answer Query and unknown packet IDs without
> changing the active session's sequence or cached reply.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
