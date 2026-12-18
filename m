Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BE1606A33B
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 16:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NS2C13SJ;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=mhaO58O6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 12E5C60FF2;
	Fri, 18 Dec 2026 16:58:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8WqRmi6nP7OK; Fri, 18 Dec 2026 16:57:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9A0B460A97
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797613077;
	b=jGlSTDRAxx7Qiy9SS4ROxw9FVPYdwR60ALsKCBMgd0krLiFcRys9i3kQZg2HdXomqiaF
	 JYFVwWcNp7l9q5Tpp/waevnbZ/TeSx6q6O1BQdmtHBOvkuPQu4ym4HXp9c8jOdGey1P/w
	 Qoiye9882fWH7uhzvYKxTH/S3nV/3aHVPkcebhFj3mwsPwX8Y8c3Aik6/YV/JDxAZFZ0A
	 9xWxOLLrXmJ4glRxjrd6ua4RF3iWCCf0ZTyMAoFSmJfgFDrJEo454a/vD9eLiEVIiWstM
	 kiBNMLXrUQ/YNmwpRsCjYBGxjieyjpV9Abux1AhQCdKuPIAcSD5AO4jprV4j0QKw92w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797613077;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:In-Reply-To:References:Subject:Message-Id:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fVMnHnzqwEHZNWxc1HFYJY3LxoIqOYMPZW30UB7cYKc=;
	b=qBHflNKfCpWftOAi4deAyUP71xhuk5q/5sm3O7VJDjEQ2zTgdDdVJbiNoT1Mu1dqLfyc
	 72He0gryWYzWYVpEMZQbD0m0zqK0hnMyj+c4CWT432E4WQv/fP53Itr1BjJPO0FukbYru
	 tPin9Gb9+dQf8FbtaecBl6ptwh7fneZoxvMpV9WrzwrsK+N23rTDhoTNuGGv9xyKaILkV
	 +R2dq6mMTeh+uTYU1cD5e5utilnnYaiWh5duOLsnU4uTvhw7U56ZlxWRLfQrQUyAyRxxN
	 yUjITZYfVyFvlFFsttmUgNjJFcnTo3sgGkjccGPpDseXqs08N1fXBsn4OXxFYLsPxjw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797613077;
	bh=fVMnHnzqwEHZNWxc1HFYJY3LxoIqOYMPZW30UB7cYKc=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NS2C13SJrhW2W7CdNP8vNuH4N+zDqrOCpvgLv5YHX1tPiuCGZxDFdelwnl9La6FAn
	 c4R5awTjJOSCd2lqndUgGt7j7VwCU0FXfRqaXtJQIAsk4MJpv6sfMZqljjWbhi7+yf
	 QWNA3aPSP3YKGrWQqWbjMGwQ6vSmi2R48mbCyrhwuc+Jd8HMUaWlMko4YZcneFovPn
	 B4kSUKUaCzx96u1Tf59eQEpeo/EhqK7e6xynIxvGQIzUmwGktbCuGdYXarOaF9zHlX
	 P+BZuMxl/ALHUirNUGgU25Mhr8RAV86OCxuMLw25AAhWiybLom2cWlFJSZWy8b9nak
	 gOGpHLJZqyo6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9A0B460A97;
	Fri, 18 Dec 2026 16:57:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B1742D7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:57:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AF0F782225
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:57:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W-UrS6aJkLhz for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 16:57:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 10156821A3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::234"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::234; helo=mail-oi1-x234.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=mhaO58O6
Received: from mail-oi1-x234.google.com (mail-oi1-x234.google.com
 [IPv6:2607:f8b0:4864:20::234])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 10156821A3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:57:52 +0000 (UTC)
Received: by mail-oi1-x234.google.com with SMTP id
 5614622812f47-53dda625f63so1307255b6e.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797613072; x=1798217872;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fVMnHnzqwEHZNWxc1HFYJY3LxoIqOYMPZW30UB7cYKc=;
 b=mhaO58O6iP4ZAKTRuGKE8d1ehb3FsZn5lU9KJ2XnZtpvNKrCRXqTKkMAH2kjkyh2ln
 NfsrXt0TaUjTfHx0/fpKDYCJ6lRAy5ew+DIlfZmYwPWXHuNVVyBRP4seCu6LQzzIAqgT
 la7L67JRzPrbGpmKNH/4cSDaHXJU+fmlUOtkk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797613072; x=1798217872;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fVMnHnzqwEHZNWxc1HFYJY3LxoIqOYMPZW30UB7cYKc=;
 b=SaWU4hZRA7B9WHC26l/wFFDeHq0KT6TfeT9bLQlXtTodq/l91Mq1pY/kosFOPmGKzF
 ZEqjzJvsaz6cyTK8Dxktp9qjqj47mZu+B0rjeXtpdmol+sW1uquOQPlExNaf06l93NmR
 dHSTfESOJBGacZIHZvPD13msq/2cETZJavbvsUau2Kfb4xA1ovHW/UJOcx9773zmegU+
 AEWaBDdYpg59BRLW14Usw3u+B74zat0PS3Bf0GgBvSrdP1UA0gh6eZ6lnJhf9Fvo3XPl
 SbH0/np7AHO9qR4GjyElmB8hDakGWSkVSogTfcQyBE/IqXEHddzjmdpM/WSXUlBxHtp8
 PEPA==
X-Gm-Message-State: AB4q+uGb/zc5SziNl5IaryMzK2jhN7bOTPoTQpTtin0SEbrloaK9yp7q
 7LVQBGWPO3HkFCrPXkFKvRl0O9/TyNKB8HBgMFNktQdg4gnvQ32R127yAdPRsL2d3gN5B1x855l
 GyyoXQc1gwXPJ
X-Gm-Gg: AZFdTZfxwWJadUsiOkXc0ZG+9tpqoPkqZJRlSu+BdbSzl/WNDV6VZzJklvywr6y9YN/
 tVNCMp4EILJhZVXUnMWa3ctcozY7natwVKufJ1DGZ/0RMzLaUKbB3ZpCMi3JLpKHIAHA32ncSUf
 Dholw3EBnjSz6db9IU1hrrGBtdKjI5fLV14fPytInMEu9LZUx8i+suwha9LBgL58EjfqTHJENSW
 pqFs8Tfa5SpkM6iA/X5nK5eZcl97NnATXtpZXOcP94kaKO+q1gRLpqGB6UvPgRihcibNUf/tp5X
 6u2omyFI4XrN4nmA0w1WTB7H8rTuYQ2FHtGsI9vTs81GUCQbRzmziOTF2zPojLQJl6sVSmgA/N3
 KCUMtkE1RAHm3yg02cnEqgmw6QT2SwLaVHvOqEybfMFNn3x+f5JyC0XlKtAmKkKTo/6hpswdAPL
 ho41GbSxlWWBTs5hXT+wtPviujZlPpNqSSJ16vyHd5m5xcZp3ri7thqfueNVReq+zHuXopfgCrY
 2CEw46PXHJ7DQne3Zsq2dkjb7w5v24afR6Qcz3RuOd9JJNaPBc+7kJV74ISK6u8AXE9NVzZq43x
 I3U9+NBq+GkdewlmXdGCrg22uIYyo5LHUijAvhoK7jcaQDTpn1m4MhhBt1ULTNSB/HQ1l8n1+zS
 ZjjQWSZ41OJFW8FSyCkwKpRt3S4Wm9nPp30j3BPUdj78+L5HfBZeISQV9sk720sdVUO0bJOubYU
 EJa353FUdpIanVgfr5QdsuCHU0Lpx3J4RcGukX+SzC16oHT0jqw/g=
X-Received: by 2002:a05:6808:4f06:b0:4b9:e65b:8c2c with SMTP id
 5614622812f47-582732bc5d5mr4969448b6e.26.1797613071777; 
 Fri, 18 Dec 2026 08:57:51 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043e92dcasm9541590b6e.14.2026.12.18.08.57.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:57:51 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Stefan Roese <stefan.roese@mailbox.org>
In-Reply-To: <20261218102726.1530380-1-stefan.roese@mailbox.org>
References: <20261218102726.1530380-1-stefan.roese@mailbox.org>
Subject: Re: [PATCH] MAINTAINERS: Update Stefan Roese's email address
Message-Id: <179761307085.1471591.7083088521108275479.b4-ty@konsulko.com>
Date: Fri, 18 Dec 2026 10:57:50 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 11:27:26 +0100, Stefan Roese wrote:

> Switch the remaining board MAINTAINERS entries from my old DENX
> address to my current one, and add a .mailmap entry for the old
> address.
> 
> 

Applied to u-boot/main, thanks!

[1/1] MAINTAINERS: Update Stefan Roese's email address
      commit: 901903cd41243df6d3c0a724cfe50d504e87ec3b
-- 
Tom


