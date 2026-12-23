Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6390606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 14:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HBvrTmIB;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oCbg11NE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8B52C80FFE;
	Wed, 23 Dec 2026 14:12:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id olxSLQ0TZ5Rv; Wed, 23 Dec 2026 14:12:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A480380F95
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035129;
	b=Jrw55C50gl0CvLaWQ9M5rr6fLHOsdjCpzYmxS7PyTNZHw1pbkXiI1djmQn2uCThtyTKF
	 7rKwHoDI/0pJ4OR0ZSyu5ku1uimUvqRa9hcPwgr3Gd0ELkeT4eVyEuBHQR6uDq3P+DfiT
	 Qu88wlEEnGBFw5AFZBQwvEZP8c22cTpJAPDgEPmeB6yB3VEVOwbM7KJeW8SH/htWyy78D
	 XNRmBoIwI1d3DMVTwNbgWLFG0O0t+ya5DisZI7pJCpVJFjjthSgCuzCeyqc/hALVI6w+w
	 EFdJrQBk7QT9hCzljtPOTUEf94bfsriMQIQECyBQ7IiiSGAfknToHpgAjYZ40prEFew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035129;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2eSuZIzLXtaf+j49NVY3jabSXAPmaWuCg7WCzalHxEk=;
	b=Ujid+iwwu/aI6COergVmvTnfNuZ+5XGfTOzeOyjmwqZ9DhOiH5LjVsLK+nPzwg2kcz2K
	 9jx7pcRR+wW1tu7DKuAsGtjDBeMHJ8aKJoB38uswGsJNZ7XJc2dgDqCJjtX7xhiVgmJIh
	 zlqG7VvNiF/nDgBnZAJz6nkQbbpVj1QUc0efxvJpYar3RciikAf+KRGyF752a0ZGukWar
	 haap/e45jrySk2vNFqALgL+v3zKetUfBP6XhG6Ljn9uGA+fP6FsYl/XCuduxA4y/sSkD1
	 dEbmjoHwItaU3QZ3Y+AWZ/5Tey5I8mcBafTuwV5fnLDhIvtYkMKwzx5pprv/J0ogkMQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798035129;
	bh=2eSuZIzLXtaf+j49NVY3jabSXAPmaWuCg7WCzalHxEk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HBvrTmIBtf/aYjet1xKFKxZcIIL2rVi4ta6z5MLTWCZO0gc9C8Wf7JwkMgICIu6Bx
	 ZpZbjotPsndZ9af0fsJQaLGuQ8FTBbZdiCpOYcrZ6JTQYYIA+UnGxSLHSLX04cKwg/
	 kpA3chaRBimmoQeibyasN+7uTyRgYD57eGUeImH9HfUoybc2yUGcwOPcX4Rm/HplHd
	 y545oZdlGk7GClwbWz8d6UihJu7Yi8hTdr++aT0RIliTHqbHFEyae7S+gDTgKogcQ+
	 kRFo53YCANFAsHZf9s4PXpfEeXle3MKB/ixprrukoWSmBZ9aDBxcASWO/HCLynFfiV
	 tVeQ0GMJ7KaMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A480380F95;
	Wed, 23 Dec 2026 14:12:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A5BF0352
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:12:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 946B760B6A
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:12:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bUnbvfyuANHy for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 14:12:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CEF1660B25
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=oCbg11NE
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CEF1660B25
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:12:06 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4ef5f92842eso1388270f8f.3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 06:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798035124; x=1798639924;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2eSuZIzLXtaf+j49NVY3jabSXAPmaWuCg7WCzalHxEk=;
 b=oCbg11NEEWq+/QhpB1Pv7tKVgLdKaU9fLAJa6lfnFejWeliibrfG1LhqGsrQlQqkt4
 K9m7Yq69c/DjN+s8uyeUhEkmRqavjIVdadPXKBuYFsk6IJDgi9LCifARaKJhzJWomsyT
 swU5Pyc+9LJK19vB80WMseiK9Fj4kLQPDxz6AGweNtLDQ09z5iKUEvTuhFQyx2u3DN60
 u+0tKS5DNRam0m0Oq3pqr/0m9aidYb2pqHSbUWBn3qlTcvPu/qO8tBVV9VzmgFP83oCI
 4sYQdIScVPEwUfm+kWU6V90hfHyVanfS9k8543NYXcBtV1F59W92osbyoHlnk4BhnUEB
 grWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798035124; x=1798639924;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2eSuZIzLXtaf+j49NVY3jabSXAPmaWuCg7WCzalHxEk=;
 b=KLBRGLdSFT860JCc5lVyvQpNs26x/ahO619wVYStZt+pxHI7qaFMoR/GNv0dhS3Yhl
 Pz029Kb/leniDynzWnZHo2RTq63ZYqvkq47AI3c9Irg5ZP1P7tsfj5hFxkweMYmBO1IG
 U7fMU9ZYfKw7kyId8LaWFalt+HMGdvBubq1DEDy41+z5N7w5k7sHILBMpI6epzB7vcGP
 r9Ymi5AxAw0Fb4e84VNi5/Ss65U/AveOBtMt4embai6qDYHLLFom3iSsl2TVtRLk686F
 U1RbIATzD84ozBHMRhavDoOIYVolQPAuqTn7Le2EkoeNVQlgPzJ8QoWoy/knnw33HWjC
 uloQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE9eN6T0aMZOGTu3RIWPVGCWmlNWf/QgEzma6jzY7S/nw13JFuKg7HonkeX0oVWJLW/aYeRipA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGRT9fX6r8bdlpT2rDX0HGfRMR224109jH0WROfrGxRLkAvg4Tb
 yrdw95uZLw2BjqncEGen2FI8TmAtyORGyzBGiM5gLP362H8NvI0g29FFqWllvdfkzT0=
X-Gm-Gg: AZFdTZe+MaJzn4RhKt7PQNNLWtrAw6pYo5KPPz3GZ/ceBLY8O3Lt1Ec9HFu72I/QkI+
 KoX8MHNwdDWy+x2uHX1/08SWCk9KW2ID+N5W9uMT637X+RdYVUeHTr0FzbgJrBREpZzZKp0Nf7x
 Tzgt2v3JukzngvMMfSJ1wLWJQpcDUNbs8E+qv7KwPcn/Hl533Q5bLfiF+DyRamJecrT9C6//qKB
 bzCgHwLbRgsEBehRfLMEKJZbeuV6Y0BNBRytIv+EnuNHlXpvi8SrsS/JhB4ffGj4SuJZnFjXNQ2
 8tBrJHfFakh5jX2WGVPbEJmeDXw1tNSgyewnQ0wZrUMt4aL1axqtWHHEO8+LlpyYa81LEldCu6/
 eCB6/CVscPuC3VdNPTwz0gSndWIiMR4xx0zXwnPUToJaCGkY2I1kVjr1N3kZBo66jAdAJuCe/7O
 XBc7BY/Dwjuce7y7XD2Bu8EXhLvBhw4i4LLGbs3rCmyzG6SFjSzJORmE2UUAFFmerKaKG+s+fsj
 ENW17v54e9gx68N8a/qrKiT6bgaDIZkqFr1kEqWSD9PKqXf901UW7XZP6nuXqX3zn0263IvEbFm
 dZNCxeaocy9oMzbvTjpwBeRp74TQR7+dsRczWGVNytP1Lid+6YwuXQE/dIB6z1mFg/YKGPK+aBP
 ydQXUBuHQodfIq5yvtIXgzHZhOEyTC+eSwcY09liU6N5d0COKE8Nc7KKEHLK+Dfx/oD3B89mlON
 6zwUugxEkZdfc=
X-Received: by 2002:a05:6000:4504:b0:4ee:5149:852f with SMTP id
 ffacd0b85a97d-4f005e129e3mr7136138f8f.9.1798035124536; 
 Wed, 23 Dec 2026 06:12:04 -0800 (PST)
Received: from ?IPV6:2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb?
 (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134464036sm9716944f8f.10.2026.12.23.06.12.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 06:12:04 -0800 (PST)
Message-ID: <557aadaf-1816-4fe5-a29d-dcf9bcdeaaaa@baylibre.com>
Date: Wed, 23 Dec 2026 15:12:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/8] env: Kconfig: Only offer CMD_ERASEENV with an env
 driver that can erase
To: Marek Vasut <marek.vasut@mailbox.org>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-1-65d35a7f7e67@baylibre.com>
 <5c774cc5-a44a-46c9-bebe-47d9511dc07d@mailbox.org>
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
In-Reply-To: <5c774cc5-a44a-46c9-bebe-47d9511dc07d@mailbox.org>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 4:49 PM, Marek Vasut wrote:
> On 12/18/26 10:47 AM, Clément Le Goffic wrote:
>> CMD_ERASEENV can be enabled with any environment location, but only some
>> env drivers implement the erase operation. With a driver that does not,
>> such as the flash, NAND or FAT one, the command is built in and only
>> prints "not possible".
> 
> Why is it not valid to enable ERASEENV without any env driver which implements the erase callback ?

Tom asked on v1 to update the Kconfig logic for this case:
https://lore.kernel.org/u-boot/20261026210850.GK646438@bill-the-cat/

Thanks
