Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AFF606A32C
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 16:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ii4Hwg7M;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=huwAFj5l
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 55B2986089;
	Fri,  4 Dec 2026 16:17:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iK3HmWKs4Kbb; Fri,  4 Dec 2026 16:17:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 43B1F8603D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796401039;
	b=VGcapT9mVo+/5B/fMeaA/abDwviqvqhX8RQw9fz9H0/qOcw5WgLpyyWnUM9UPP6KGUBK
	 hj64W2zl5i58Wt5uNc/C6mkVkqLWimyeWh2ev47s1vpZgO7+BV2TkxgHM8h1J/bSprz6m
	 0AQx0EEsHjjtx+7lGDOnSD6KV+GIo57M0tHh2/2uMR/Nw4EXKZZ1DdZGpkOrKCS5yZ4Km
	 dzsI86lP86NevSpv7GQA/XLO/BiaXWtXl5U2ig0ZIR0I4KuRiqt44BwCTjDz03zQBIm/Z
	 RIJQrou6cqyltxHveMrUNSGuu2TL1qC+UEuX2lYTe5bvR112kdRbEfKazg/nD+mersg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796401039;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=uWhCiq6k7LGxWMIl2mnkGnZcZH+a9h6aGMppQ2yBNtg=;
	b=VEatYhvNCSyf/Zez0QqeyktMB6X2F/skeuP/zXn/2obtTfX/EZgoSAXzMQoRq+D+jk7O
	 FtJXZTF0SdjolrDHu9ZLCq1tGHGFNd8l0lvU8Qcn/GEVLp0vXSsZLLrtx1kF4LVQ3GUsc
	 SxdPhA4o1Tp0qIRATBiC03eOJH5otYcQ5B9GkF6e5qEzzJvLpCZ5V8LI2/EP31k/jAtuL
	 jLFL2tQzr/mbDENZfS8EcPD8vSpp4uk8f5+GZ/iYIlnMqN0wPG/JfVEpo/WG4NUwFi+TK
	 qWoHrud5gqLnR79TlAINZxR+YWPKr4BsgaOVU2wXQq6U4qZy7OIcaR098kIGUZVz6xw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796401039;
	bh=uWhCiq6k7LGxWMIl2mnkGnZcZH+a9h6aGMppQ2yBNtg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ii4Hwg7MVDltRlWp5hXxoBVlnV60CquWhH4cOWqB2jEnIozAAoqJeTvNx0StFRJwR
	 1/xniG9ZNXVvZhZFBUcFEEw/Do7tt5ppADjz+BzI36/AZFH6K/BXQqO56RM/guE6lu
	 C8fQogYPQUrR3Rp29raN0T80jGnaZH38HAT9jvxIxyc1zTwodI0W6h8hlevkvQ580o
	 vlgV8kOIb6j4AcM40qdAslgMJ2EhEXVgdVPaw/aEWB3oQrPLvtifqRDyCkydg50TZZ
	 HkQn9RgSS8mEUPt2aUqhS59zqcdXaSQjlfPgdYemeHIgQ3sMQO43Hq/Jzku4T/7o/v
	 vIQkmSMDumfmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 43B1F8603D;
	Fri,  4 Dec 2026 16:17:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A93269D5
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:17:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8F62061C3A
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:17:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uoXRNI8OZpHI for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 16:17:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CF01B6089A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=huwAFj5l
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CF01B6089A
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:17:14 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-702dedeb70dso539493eaf.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 08:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796401034; x=1797005834;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uWhCiq6k7LGxWMIl2mnkGnZcZH+a9h6aGMppQ2yBNtg=;
 b=huwAFj5ll+/Yhp5bHhvq1s4Vu/ZzRknXxyPL6hfavvMrcQ/HBw5tBKbUu4seZynAHi
 stkzF+b4C/MI08eQBksbloYIuCCnlcv6Nb6+Idp6guFp8jFyR0UvxXSn4cJFI+Nwrhds
 PFeNMCdb9nlbOQb+KBgS4HcKUosrRVIC+bAuM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796401034; x=1797005834;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uWhCiq6k7LGxWMIl2mnkGnZcZH+a9h6aGMppQ2yBNtg=;
 b=ZG8hUvmB//uOIMygfgloNR6mBPjWRQ8c5jat4E8TKuH4+LBbqsm8w43Z5b0+6dFZJt
 nvzpKYeB89QC0q4P52J0rl6TBT2pcbYe0zweHFsurunACD9YkK/S5rsk48pxVyHvuYsc
 sZ1FC4VDV+1NbDbGxxolZ179GKt+qnUK5wxJgqjjIFAnMZ356F5+/tfiTkbeB3d8pCNE
 jwjRlI5vHrC7O9NogfBpa0F/TueredxcPiUO28aTr5QEfTtH1BTxzCuSKWkK0zdhLpYm
 QWQKpsfzbDU06Hg63laLo0V45U8ke353e2ou+p+NLq60rb5jpaCxNkxv/xjnUACLvhGS
 5Ruw==
X-Gm-Message-State: APuU4Z/bUZid2wRDw/39BmWPDIPBQFk5InhWkMchPbPN6AJrkH+WuP5w
 +PAkG9qA/waP6TJFPfsaj2Z7bmKzbZBlWE0HP+xCQ6Kq5KW9nS3DtlLjvNWX1i3VGbls3hHc1nj
 5T80U0AFGhQ+q
X-Gm-Gg: AZFdTZeljqICsGfYK/R62O9VPSS0cCOD45VnzfMCS3Ox2iQK+mJvxbuPLODalkWTptn
 eMm9tbSI6SSILMK4kaLFQyTOlZHqeXGFYZI/iSZHLSjqJiHLPvDgomIp597gNZmk+Bl1W1GwjUo
 eHjIfTFSyGpH3fgnJVOTKkShSCPK+uuHghH65OQXJRlK7DuCBaRjRX8Rl4/dJknb7lFNow6Qa4K
 uUbFRqHBitYboLKHUUn+qter9XQHgi96sxf2SsYjXi4yUQtYp19Has09pg6W6jFa1IFmsunMmY4
 552YouUGws9uMJnxdk5+lBkEfNqiBIuQGTdVigfkXuGujw7y2afoAnuugPaYHXF99xkfwJ5FPJ7
 lv/0JmTohaeWO/+WmscVGoBw7SaZZz6Xynw92Gp4dBV6kJ1iSfdvWARVtpJB+g5O33VQ452n1ee
 TT2J/piRXoYWzgTjFgRB7qnE7R7ViB44L66ZA6xJgbn1uisLb5Se5aYFf2kh2LV0zz/7ZdkpoCD
 uNZ+PHNaI3NRbF4RDo9ekCrrMvABccTihwdEVX99D5WwBj0u7/JXDg11xYwmvT9k+WE/PAnKh5J
 eexSB9Xwj4IqBv4yPcuEczlpVcalOgRbngdi1S/CYveTQ144V45LzhK4RXRWBPLqiXED+MHZgeA
 1+IT8g1zfAS3OjPynv9bNvLQ8gj5VnU0Q1f8yN5WjUg8ZapTaac6tI0HkFdVl4Ldcc5+5+JjtP8
 Uggueo2KyX3KAD+tfSLPVzml70F5WeIQ==
X-Received: by 2002:a05:6820:3383:20b0:70d:7aa9:8618 with SMTP id
 006d021491bc7-71bf208c0b4mr1660240eaf.63.1796401034053; 
 Fri, 04 Dec 2026 08:17:14 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c00ab0e7sm1623701fac.10.2026.12.04.08.17.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 08:17:13 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Raymond Mao <raymondmaoca@gmail.com>
Cc: Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>
In-Reply-To: <20261203233947.1877578-1-raymondmaoca@gmail.com>
References: <20261203233947.1877578-1-raymondmaoca@gmail.com>
Subject: Re: [PATCH] MAINTAINERS: Add an entry for Firmware Handoff and
 bloblist
Message-Id: <179640103307.2133315.3598104191760117497.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 10:17:13 -0600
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

On Thu, 03 Dec 2026 18:39:45 -0500, Raymond Mao wrote:

> I have been working on the Arm Firmware Handoff implementation and the
> tests that exercise it with TF-A and OP-TEE. I would also like to look
> after the common bloblist code, command, documentation and tests.
> 
> Add a MAINTAINERS entry so patches touching these files reach me.
> 
> 
> [...]

Applied to u-boot/main, thanks!

[1/1] MAINTAINERS: Add an entry for Firmware Handoff and bloblist
      commit: 3257d2b37be49c8570b31c0f56adfef15671f76b
-- 
Tom


