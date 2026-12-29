Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A809606A6AB
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 15:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vg/jjZLA;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=i9DmOGBq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3F29780CDE;
	Tue, 29 Dec 2026 15:27:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y_J-jTIFsCD4; Tue, 29 Dec 2026 15:27:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A0A1A80CFE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798558063;
	b=nFRWRV+38ys+yRMWQxmdywEcqec16NT7mOSmWAJ2sugVv+hU2tWs5Iyzzp7N+ISc8JCP
	 SUZZ4NZPdyZlSDTg2tik92zUxeS+pffmtUyv2gEQQZA/Evf80Ze38gQLl+SvtMLDsmyop
	 mJepys0f8qi8E8iIHh1Ux1PhcqjeQ9qZAby2hDzosS7UayZSQqZF1vAfKgq0K9lEZi/SI
	 VMenpoXAODp8JPrdUtQlq2uAokmbQ9XlCUgdd/Enf2C6UxK1pwXF2BfCWkhcJgv+ZMdJw
	 S3wT9EboOsW3dNe9XhOIO8jSa2dgBCAGf/Gm4re81WTRYSiga5SKZZgOMSOQId7AA1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798558063;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=k7bUEQ79GbV4IbBsNJHI1i9W0+6zTZJzrBYVudK8RUM=;
	b=qxgqjpx+Vnb6CbfEBdbAKQzGadYM5YRUHTJqVxwXuohJPinRk9gbWkz3zf6s6R8MqrDh
	 J8F6PzAaOBvjHGyqHsI2hUXAKz4pmVOmbhQ2j7m845a92qGYjgzWNU0ax8jQFMGp0fS3Y
	 S+8o2wtiKoo/L6V22L1dYd+E1eZnGhCxRksFlwD2I5M3RHBVANfeHJIACp67AzGBPTQpj
	 HjkIpWbTqLkVehmWY1SGvljnb3jRL2ugrk9XEkBzW5wOtdAzE663Fkpa6lPJg4sdPI5ke
	 pE2gJiGlATEjdPrMmklAZi8KiO+Q0hhqffpA87AgfHCPGju/U8N1fsQbNhf3raTWsCg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=i9DmOGBq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798558063;
	bh=k7bUEQ79GbV4IbBsNJHI1i9W0+6zTZJzrBYVudK8RUM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vg/jjZLAQeZqc9Ylo/VEQM3lcllNV3XOfmj+v6zqAsS+yNTshpx34hniKVow+rQJQ
	 3JkDxX208joJa2ZIXAM7+afCuy7txZGhTwKdy1GajMX0LKWbgo0+rJZZywa2PpsKqi
	 +3Vo4okBoBoILhmTenlJ7LXrUOqjdLIcJy6js1SprD1T9gOx6uz9iFyhfv3sjUEGYQ
	 P68sJWD3KXYxH4527+bAeoC045ZR8gsDRcR6C47f+nOj9w7rOSxV3Bd2Ulhe//8eUW
	 7QhQnHA4xicTHIaue/jmWT+eWrzukHKWLEz4kXjELj8VDEsEAC881uNnQjAz4IC5/e
	 jetmtwba56K4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A0A1A80CFE;
	Tue, 29 Dec 2026 15:27:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 939992A8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 85DB580CDE
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1eUpmuIBge5s for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 15:27:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C5D6280CFE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2b; helo=mail-oo1-xc2b.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=i9DmOGBq
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com
 [IPv6:2607:f8b0:4864:20::c2b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C5D6280CFE
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:41 +0000 (UTC)
Received: by mail-oo1-xc2b.google.com with SMTP id
 006d021491bc7-70059e4dab6so3205801eaf.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798558060; x=1799162860;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k7bUEQ79GbV4IbBsNJHI1i9W0+6zTZJzrBYVudK8RUM=;
 b=i9DmOGBqD2p2JwRj+VTqdZyxMVA8B7jDDbZYDFFZ9v3Arsm32HBTe9pm39kKh3OikR
 Iueh30aCFkyHu3fOdr2aIaLV74tf11fJ9BZ6611iOLiwK5ojx0yBe7hAh62ATGkz7lEX
 vm+CKlCRoi32FSe8W8oYHHWlM1G1IDuax6ets=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798558060; x=1799162860;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=k7bUEQ79GbV4IbBsNJHI1i9W0+6zTZJzrBYVudK8RUM=;
 b=gb83gBNy0Be89Ui04zqAmdqTfTENVZ2LaYxExguW+NYK63atdy521P2GYx4IxoCQpw
 kKQYbyfZh0DIXgmEKoYI/SywhEumVQep+bzn3jY9TlkRJy3bAAXaiJmEA2ByZEdBbUFb
 OF8xoNxQgkKio6kv+5vySP9IvpZV3grB1zhOEjv4TTlNiao+JhDabkZXONsUU7fkYfnF
 tQX/6eNp37IJERh9/iocHStu+1ioL39zoBzYb2U5KYuqDL0GNczagdXXtBXKs/qHLg8j
 hnO3hMt+Gpv4gdtFLCPXhUi16oi4A1Kjzr5xr1/zGquBvdst6J01T/o2xqzyyuB6qLCJ
 FBGw==
X-Gm-Message-State: AB4q+uHkotqYOWreAhL8csyewBb4s9OJE5dDHpIrxB2ddwkDSGsLYizJ
 ql17e5aIV8IX2o6KwK1xln9z4M6bwKMmqTCUDrP8LdbEfMDz82FlFbmHPgsCjL6YN6A=
X-Gm-Gg: AZFdTZcnjgPf/74A/NYyO0NBJ/OpGsy4OkhKPWPdA8Vl6BI/rpzIXiteQFC/wdFF0Cp
 IZb+SesEQXFYwTnij8QdxhWBGq3qVJZ1BwjpYi8g/Nnvq7zPVlqty2vrsrq4kUr3QFjnhGUDQAb
 Ap1IAaWaMSSatgoozJ06k+Y5Pzwdpc++S9MLiOcyZbVEx3NytL93FLEsIJdMktosYO15WyS79gx
 likLF2P0wxDytipNzFWfsVpGSSR2uK11+YFFkOVoyZUaOd7ONxneFtlGmkB5Qp+cOTj7uK4miUV
 cEdqOAAUwaweh8Gz3sJtp+48socQSjxWcmkGDiAp3dKVyJAiWOakHWKoQ/8OSp3UBO5Cx6K7MHn
 He0jaZyB+pM8IwtkC//vv3Pj34aSqzhBnwR/0MZBCHFnSkEaRdO7sXnPOXrPpWMERh5XVTOc2Ar
 KnVqkAuWgZ2aLHsQBsAyQ9b8ELr22eyaUT5zFg5PwQSnocmg/SQKr4rZq4RDpQRccjV6d6S+92l
 S3wzndiZhAEXtxaJTj396qofb/mUGuSt6QG7VKzM65OjjC0Z/xZ6PMafG3XCOddNGIhecPwfLpK
 t9H5szMrVl1V2snBnbUEOO5fHIwMWarADcBlGl9SWLzCxwk6Jojnlp2PpPxRrPGfiXV/rhBaZin
 xfreaXNyGAO5ul1Z98lSe+Hoonsl7WMMAo4joX2LGXdinB0rt199BCwoqPbYtknuqcQItgg6su4
 hY5ex9nnVbfnbhIfJC1Omyjqdg11sAQ3D7H+fS4llewdT/TroyQVA=
X-Received: by 2002:a05:6820:2214:b0:740:f0e5:8a54 with SMTP id
 006d021491bc7-740f0e58df6mr14832632eaf.56.1798558060448; 
 Tue, 29 Dec 2026 07:27:40 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e6b8164fcsm23129774eaf.13.2026.12.29.07.27.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:27:40 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Gurumoorthy Santhakumar <gurumoorthy.santhakumar@oss.qualcomm.com>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Mateus Lima Alves <mateuslima.ti@gmail.com>, Peng Fan <peng.fan@nxp.com>, 
 Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
In-Reply-To: <20261211-armv7-sctlr-span-v1-1-de521d79f847@oss.qualcomm.com>
References: <20261211-armv7-sctlr-span-v1-1-de521d79f847@oss.qualcomm.com>
Subject: Re: [PATCH] arm: armv7: set SCTLR.SPAN early in _start
Message-Id: <179855805971.3959964.5809076386427489292.b4-ty@konsulko.com>
Date: Tue, 29 Dec 2026 09:27:39 -0600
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

On Fri, 11 Dec 2026 17:21:23 +0530, Gurumoorthy Santhakumar wrote:

> On cores implementing FEAT_PAN, SCTLR.SPAN == 0 makes the CPU set
> PSTATE.PAN on every exception entry. With PAN set, a privileged access
> to memory that is accessible from PL0 takes a permission fault. The
> translation tables U-Boot builds for AArch32 map memory as accessible
> from PL0, so the first privileged memory access in an exception vector
> faults, which re-enters the vector and the CPU hangs before the abort
> handler runs. For example, an external abort caused by "mw" to an invalid
> address hangs.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] arm: armv7: set SCTLR.SPAN early in _start
      commit: 916d25f3ecbbcd00822c4f54eb251cb87150a277
-- 
Tom


