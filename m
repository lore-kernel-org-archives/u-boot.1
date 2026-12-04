Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD013606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 14:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ET1gFZDu;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BOaHPOAt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A0F840E5B;
	Fri,  4 Dec 2026 14:31:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G7_Kr7OD9Q5A; Fri,  4 Dec 2026 14:31:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F12BB40E9C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796394699;
	b=pRClP1HlVbBkl41tZdJes+qnL1ptE2v+B5ZFMHWW5ecqPxqGeHvZQrgoIUMDOtE+Cko+
	 qITLbmYXj0vR5RoZgxQVppmtk8+R+djcIUvhUABNv/o0nCLkd047qJydszR+XkObopdvk
	 5zQY9v5c7sJjcBHMgHIC7ud0hOI79H85wlGbDuSpmW3K9MOm1kFK+67KeG2hDHu5JQnfq
	 ICser4bSIaXoefXq3X34xOGiOdy/L9UFSQytfOP7Cx3kqUEyNVHRhslCcxZut3zl9dXRB
	 aTD+JpJ613017LDZut/wkjw8zSyGyXNgpcR7z+1hqOpsDM3ZEn44tfsYYrMjZO2pUzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796394699;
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
	bh=79B3ik5dCR8AL4RCTxEINleku7e17SsFZ/qugNSH3W4=;
	b=YpyKNhZdmdXvQWmcT5j12BzPDf17yheMcRUh692u/pGbqu2Q0cY8/0II9/vgO4TUneHB
	 sg2Dp9hTEsxntX72zJXcatZbUy9yL4pGa/ZWK8zQoch/sE7ZJSUPb2kO/Le9ur7vN6zo5
	 y2ACW1NxtdE4L32CHxmVIRstnen+jH/Z9OPUA39Xh820CJ8es+OyIQUKJkioaj/9klOIC
	 uU9G/9xrVr4aTADwPr09UUF86Fstelx7mN54RLuU5qdI4Bjzibei4D6dHEJNbPTumWslV
	 VO+XY8hEgUqI0oAo1U3ZPSMkTrIBIr3UQNKL4rRZgS251U5SbRSvYXWnDy12Pxv6abA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796394699;
	bh=79B3ik5dCR8AL4RCTxEINleku7e17SsFZ/qugNSH3W4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ET1gFZDu9QBjHkYwFwXx2djnj9fEHgrk0VkvTiBC2US3nLnZzzNE18K4Hiwy06Fjh
	 3KxQvBekf7MNHhUZ29hFsd95/IvwTE9/u6eCjjjRH6Vg326cnQ3YHeMpePP33wkLOR
	 cyZMT2MYxwl2uJLl4//t+vbA7TrzFDUYmedBYPJ6HtFeTuaeyDPdNUpzXG9rwQz2ph
	 +LhuCTH5hnrig65gegn0Vic7/EZucxSX2/XRBgyvHR1i2ETf6I/ail8FJmLiMw7/Rn
	 QLDI4fGehCNGjM1SUQpdUcu21uzMEmYyW5Nf/bj4y9DBcpg3u+uXOA4PKuaqfo+F8U
	 oa+GoucTZPWhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F12BB40E9C;
	Fri,  4 Dec 2026 14:31:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4BB999BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0411861C56
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t7_qwoBSAV-x for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 14:31:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 15F9561C51
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=BOaHPOAt
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 15F9561C51
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:30 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso6048585e9.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 06:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796394688; x=1796999488;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=79B3ik5dCR8AL4RCTxEINleku7e17SsFZ/qugNSH3W4=;
 b=BOaHPOAtqgV+GPahrdh8zRUn/HyAbicQyKkmpnDK7jsDoabKi0IsGwdzXRpXOuJSmN
 FfCfqFD/ZyW0Oc5FcM5tEoXlxwjMF/kjLmpS3IdV65qzBfmjcaOQ8ksLjSvLODZ6ZPYy
 tHmL3a0nbCFenRj/+435fNC0C7OTIZPnIN1vd0EMR+KoWZfXXObSANuinS3jAay0wH0F
 XeetfGUrSx5D6bjf/2WVZuxcOPeo9VDObsRx/BrKZPV221Nj1nSgvA9KCgyTv0HbEJ80
 0ERe4N/kWxtmPmTwaHjqZyylDvJJbwr68XYIpox1ewuZU3zWbtynQJJY/tmobkhXdB+V
 qKXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394688; x=1796999488;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=79B3ik5dCR8AL4RCTxEINleku7e17SsFZ/qugNSH3W4=;
 b=SXT2ytHE9FJNuKuBXViZ5Rg0SnTtT7xyvOun8P2IaA+NqK97MuJtqrXhL+dbUhLj1E
 rKNZlyV38ZxMJOZS8DTmGICaDrOzRZFf/DyE9/B7/TvkdiR/IlRCCpiptFx+FI6jZGiU
 86L8x8CVZgzTXp/LfJH/ZVhr9pGDmBPqxucv3FnDhcgyUrFpgV1yc+ymWWmlmRzhSelB
 thFCy/8N8p6rLheyI84BD5OAL/how3SssrFrwmGqG57EAUlfseMqqvjfHvB1FWLWQHpL
 t9zb+AWZZW39RFSLtRMBP2fnrX6JASojEQWlGeX2jehYHVrxBmfAdojORrCL8yUh9ISr
 AURw==
X-Forwarded-Encrypted: i=1;
 AL+hErHZ/dWjm+M6OnJAdOHApe3IVc3rNSvJA3H9li0LxPteAda8j25nPLiJvgRM8GA6/Mbp5Rci8sU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/VxLFu2fwu8ScBQnhoEbJNRf4oSb4p4qPZ54aF5RCL0jZix7rb
 OVvnHI5yv/eYfbUmO4W45AZ5xDtXTMtTeCzpduTPM6t126lTNtcpB1uYTmjqxlaiUUU=
X-Gm-Gg: AZFdTZcmQYYk2ix1G2G8dhBHbLzTd8pUbfs2LRpKlizxpObJ+Yl5Y5uTJ9fe3mGKT+E
 Rfu4Etugds8eOPvoA/BIgrA7xNXDveSlUdJXk6EnzfJ8RaQf7vBnVw05RtiSmuux/XP1siVXgdO
 eg/5ub99QemslCDRKiKEbpRT4Yo0bREsEF1FrRYYbGhYv1QPbPeuL8butnCaaUB4SoXmdnymMfz
 ey1z7leeUERSiOsFthqYTWRGBAYGQ3E02roJummSfrrKsXgvycPxPrnk/sZ4t/U626GfW5sO3OJ
 YIdFrr493Ls+5jPh1XEckAPvyn9klG8eMivdye+3bKIzo1zrZJGeRGe4oUlgwzD6M0ig69F0l3R
 CCrQexYMG9T6RVBefUSNwxqBI7sCcmYd86IN0DRz6Gv5esJBH4OvA2gixOWNeV4QZjrlOEX8MX6
 QhG6GEEqOhcTdEKudNDCjlOiF5lQJSDgadhaftc0sGryiSxvL0VIWkkP4xV93YEdAZof1YOOtY6
 B9VCkGKCfA0ZRpz8FFZvD193eRS14+rcMX7lQjXECLE9axwCN0TV8EaOtxT75HcOg+v04FuZ79q
 eXWQ+wATo+2owY9/nFaX3uoP3b5qaMmZzWJ80HymL+tqrBzrjeo=
X-Received: by 2002:a05:600c:840d:b0:4a1:fbd2:f689 with SMTP id
 5b1f17b1804b1-4bbeb8bc0f2mr52110475e9.7.1796394688427; 
 Fri, 04 Dec 2026 06:31:28 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad3a5sm7037333f8f.9.2026.12.04.06.31.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:31:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 05/11] net: fastboot: negotiate the UDP packet size
 on Init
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
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-5-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
 <20261201-submit-lwip-fastboot-v1-v3-5-bcde28f6d2f2@gmail.com>
Date: Fri, 04 Dec 2026 15:31:18 +0100
Message-Id: <179639467890.4144025.960621317863613832.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796394680; l=489;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=UHNxqOkIbFNu6iXxoP2AjNTGz8OL3HP6P10J0HNMTLU=;
 b=7SvKgcnQhcmi9kITs+ds4WDUG7dbbQGH5i2h4I+UJJEBH1c5pIPqp+iUdt0WUxhRa0OxMS04t
 7hyKlYQ9sxuCKgBc2ohJbm8JOSv5846aAm5d9aXo4hWJP7FVrDaEnba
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

On Tue, 01 Dec 2026 14:32:46 -0700, James Hilliard <james.hilliard1@gmail.com> wrote:
> A host can advertise a smaller packet size than the server or reconnect
> after abandoning a download. Validate the Init parameters before
> accepting data, report the negotiated limit, and reset command state
> only for a new sequenced Init. A retransmission gets the cached response.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
