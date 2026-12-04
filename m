Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CAE606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 22:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0bNdQMwc;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=HlT8y/iA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9144560AB6;
	Fri,  4 Dec 2026 22:19:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9wswxcUc4zOf; Fri,  4 Dec 2026 22:19:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D6547608B8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796422774;
	b=LhovNH6yiHWq/CVGRfPCr0lIyfL6eHTePnUFRDqJk+D2o3rd431e5bCBNsie1wu3OZAk
	 5BVypF3UMQ709g/WBZcZWF9OSkv2pxGzMW+4e93hnE53uf3gyD3lkA81BNh7VdItw6Ip1
	 mAf1eXw7PiU+lC2dEt1IGszKKu+7pMerc6b09iOfcWnIo4BqUr3e2jC4GUf0aLCXbOOp+
	 g2pvrf7pH1VwtGdAeH1DK36j1fcdpmj4J0josJCk0FHIF1xYPbRfsmFu2JLo4MiyXTa0D
	 BN1yqiZnqyecrgFcsIheAgKDPIoC0xqf5E+2jmo9vv93wycFGw8TGvQlqaF/wXuYoPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422774;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=APM0J+2/Cm9dNc4w3jZmMDqMogXqquiNcI45T73p1KM=;
	b=EVCF81DHFNQoPlqDolq82oQaMOCM3q6pYIkMFJVeCP7ZtUyRwvONRaVLZ2d1rIe360Am
	 gECBHMpdX8+bYpH6GQAZiPJLI2HaIpfRuEwhp+Xrd5k5DExFnwx3so1CJBwps5iSe5CYg
	 P7HTLeDa0uTs2SWk0lSaut4UrzDyqMj2m0FY2Rbjc940rJZcbn216iL2J5QlTLI1iIjt2
	 nOxDv5LS93d1wnRVMpjlpoIu14v1gaeHinQwD0rcXF/mkQ18NUpY2QY43aG3K363fOzYJ
	 21ZW3ITWIYYqVXGgE2M1H+75yAQQXZy+Jh+rEAFDGoaI07z5CDkBZx7P7jngVY/gaLQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b="HlT8y/iA";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796422774;
	bh=APM0J+2/Cm9dNc4w3jZmMDqMogXqquiNcI45T73p1KM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0bNdQMwcWaipcUSqbeL8jOS8mtFD9bWl9OioYjNwueSOH9+7tyoFIJK/kRfojgXLa
	 L8K9Qzbf1FEJRWIL/B1xWyCYc+HgEOONhptauyql0OQBUdHDKLe02nrqvPQz0btgPu
	 IxtFjdgVzoYyqzrGKFLO2kTPgeONWLGsdj38TA9nIppANxWWgAz6/KX2rofNFFTYPL
	 wkoHo7p8sXyqzGwZn2mkz3OGZBp422tVLxnBKdx91fR7gHuFMM2k8mlGj6cgVbtAO1
	 IopPqlM+yKO5G+iuHJMwJqWxiT6b8VprxuiedRi1AsCjGZuTGlqFn+RG9AJnKiMQVI
	 CCt/d/Oh6qSJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D6547608B8;
	Fri,  4 Dec 2026 22:19:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 73720E0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 59B04608B8
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3HYFkJo46f-m for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 22:19:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A95FD60640
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2f; helo=mail-oa1-x2f.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=HlT8y/iA
Received: from mail-oa1-x2f.google.com (mail-oa1-x2f.google.com
 [IPv6:2001:4860:4864:20::2f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A95FD60640
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:30 +0000 (UTC)
Received: by mail-oa1-x2f.google.com with SMTP id
 586e51a60fabf-499f20c7054so735958fac.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 14:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796422769; x=1797027569;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=APM0J+2/Cm9dNc4w3jZmMDqMogXqquiNcI45T73p1KM=;
 b=HlT8y/iAFDkummoIpw61R40Z/xarQRsKCV/9BeDL9ri9t+IO+WuTNpXYm5xw4Ax+rq
 A/LXYx8hpO+soZvScHuVIXmTiY1MwfM6X3UCOIdF7e2yXGSv+RyVby24CKqH3WQfZuid
 O7yUVqsgsY6HNe60tiuFCnBFq/b0hDyllnc64=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796422769; x=1797027569;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=APM0J+2/Cm9dNc4w3jZmMDqMogXqquiNcI45T73p1KM=;
 b=1B1YHw4vT02CLU0F9J3WoktAkCk298t0+iZlOx/PUNayEn6xnb74Gqz49YtwxuIt/d
 1pHlqpttJd4iFF0QoIPnwvj1Zz/sTcEm3+4Sp10kZGgb1BDVthzoHZ5rGHFwqiWxN9RS
 Ye95kt/KYjuISc9SlzG7rIEQIeoeLubhlf/lASzvex4tunbterzaGDR2z8IFICnvf6zy
 IPUsJotcl47ADQQCiLuNWZeucAXbIkTuzobq+leu6NybDIIBzRLMtJ8vDxG/Ww48ulcO
 HmNyfaMP309x74jVOzZfhhTkNdkOnLLQ4oFqvXIQTRtqpxPPEZFQOAYtqNInhau/9mDF
 qpIw==
X-Gm-Message-State: AB4q+uHcWklcOgKHJim2cbCFvChCQcR8DEag7678X+mcvWmXjsOvEKPO
 9ipZ7S8NxKnn8lpNEdKRi/VdQs4iqpfHioCw+fz3i8QLpSPEKpK6mWryYL5YKBCyMMY=
X-Gm-Gg: AZFdTZcBbKwQQ2k8FelBcdLbzOlq+euRzBWFZd91SOzapJJoGyzIXbKAG75qYOll5Kl
 C7Dak5w4Fua4Z/5RIQkGzQA1z36QraS9WzOCZ0fNPGMltMTq+iB5IYEh1vuFa8FnPMp5m8VKWbo
 ey4GL6ZlC2Bvs3pGxAKTClGNv9Hm1sc4NVIrAS6mXr1wRlMkdhl90MuQFmKnzB+R5M8gIu78K3C
 vhWvdTqks7ceVq16ZcDyOVhImMlOuPnwGJxSwsc7RX2dIpSJs0/yt+1C7juwookk7lK0rNMAArY
 2pcuKyfEVLVhRDJ11aKqlq/g3HKFMRssrMIegcZoLDInPkS6hnmrc97ghDvDPdKyrPiVcsTvb08
 UVxJvO6YWhsZW1OgyJOh1RcSqvz7VwXJoRZ2TykXXmuKs33olsZgwU/cEWqvWsa8U/w6KUqvYep
 qJ+9MdDcXxmNP4ZDfPg1GlecijC+BLBzDqLAOV8Uz168SYM3yjbQaTUDOhI/D0AiuZwaWn7lUwP
 rLu304B9adB3kezmCXF5sVrmClEP/bgAIRoP7Qf8UhqSU0wqnjIq1BcT+Kfh//KKReOBIVBRqjI
 4IIqsVbuSDN/brQoJ4HghhC9SwCX+zEl7HfIcXFnB2t1g4eTj88wLPRK57BHqRD3asFVfP4EUtJ
 zD5y19qnqN1xf1NmoZsJIriZsFla1bHQ1orroZdfAPZXBwozdhw4gQKsHs4H/0hC4ulBr/Mfgh5
 nhK98DXPfEpOMhC2bCxTyGPM8gjIT1QzE2ySrG3tX0FAfi1z30rBo=
X-Received: by 2002:a05:6870:82aa:b0:475:a1ec:9616 with SMTP id
 586e51a60fabf-4e3d6612dd7mr3044427fac.24.1796422769293; 
 Fri, 04 Dec 2026 14:19:29 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c0c702dcsm2344048fac.13.2026.12.04.14.19.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 14:19:28 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, "Julien Panis (TI)" <jpanis@baylibre.com>
Cc: "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 "Andrew F. Davis" <afd@ti.com>, Peng Fan <peng.fan@nxp.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Nikita Kiryanov <nikita@compulab.co.il>
In-Reply-To: <20261125-v2026-10-next-topic-am45-ofupstream-am4-of-upstream-v3-0-7f5c72c1116b@baylibre.com>
References: <20261125-v2026-10-next-topic-am45-ofupstream-am4-of-upstream-v3-0-7f5c72c1116b@baylibre.com>
Subject: Re: [PATCH v3 0/7] arm: dts: am43xx: Switch to OF_UPSTREAM
Message-Id: <179642276773.2436782.5852778715886658675.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 16:19:27 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 12:30:27 +0100, Julien Panis (TI) wrote:

> this series does the final changes to switch on OF_UPSTREAM on am43xx.
> Mainly it adds some -u-boot.dtsi files to define tick-timer and other
> necessary pieces. It changes the defconfigs and removes the old
> devicetrees.
> 
> This series does not have any dependencies that are not merged.
> 
> [...]

Applied to u-boot/next, thanks!

[1/7] board: ti: am43xx: Remove am4372-generic devicetree
      commit: 8a66c840a8c2138302bef4860427fdd4eddc24fc
[2/7] arm: dts: am43xx: Add missing board u-boot.dtsi files
      commit: a16548aa8b1bf9298088af2b23192ca25311aa32
[3/7] arm: dts: am4372-u-boot.dtsi: Add tick-timer
      commit: 331667d0bffc83b7154e5aa6b18bf2143de79131
[4/7] configs: am43xx: Enable PHANDLE_CHECK_SEQ
      commit: 05ac4af4407d9d012defae7899d544448196d7bf
[5/7] board: ti: am43xx: Use aliases for USB controllers
      commit: 60e149f4b31b4f8ad9eb0b623b3d7ed8614fd4f2
[6/7] configs: am43xx: Switch to upstream devicetree
      commit: a9d68c9c07cbde89864c925cc46992d1dbabf12f
[7/7] arm: dts: am43xx: Remove local devicetrees for migrated boards
      commit: 7b5abcb00f7a059f299550780eec3462668450b6
-- 
Tom


