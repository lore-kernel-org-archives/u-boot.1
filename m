Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2525606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 19:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WWIGMy53;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8b5O2pz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7D2B940AFD;
	Sat, 26 Dec 2026 19:05:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ijOehfdDIBuY; Sat, 26 Dec 2026 19:05:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B0F5F40AF5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798311901;
	b=CwCx/8fbvSkwOWXLczXH3eH0B5pQOsR7wJvpDm1l/eWxMB/IraeZfoyYbeOEnwyCoLIy
	 huAqf7bAMneEAiNhgAXC4zjKc73aFp6xCxXWV76dMIKwnv+8yn6yGuhJ/cizSW7qALvYU
	 GUvLSswoyHNUUN+dS63Gf3nvil9DvX5mN/QbDFJL2HIRvI+DrHdavjMCKYhW8WJRjlNSl
	 76el6qXJj7fGpVKbQ95l6LR8pVnrYJ758mw092S9xLNptFxju3C7JCnhi+Hoi8q6b6KTj
	 BWMpriV5zo1EjKxWqdXJGtikLFUWgfOTtsnDquyscCzrG1gRaXuifscfiPSJOdnCwBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798311901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vd8WXJ9N6rc41OkZuZQWS0wE35CuM8mKnVa/0X4QH68=;
	b=JGr9GTqsV8B/eaZ+NsbAscx8B79YFoOQQgl5mXfxAUlPvHig/MVEmmchmvqI2TnkCR4G
	 fJRqlueewVVySSI/7uD68iZPCn7T5MY4t9AGTpgL7w+oPZT4VSLwM64DIBWd4MAHT7Jt0
	 00x3bf99PBRGifceqzNTV4PBM1BmQEBWiE4wJ8QGAMsmYxoNeFcv5MK4W2PdCAdxylQKL
	 9pc98eQ9dwB3MrLXn2Jy226BRYO1d9il3bls5tpH7RvErhBKNSa6BcDgu5qH9l7yULxeS
	 YSIpehCiVZxNq1sqjdH5Bm3N05SwZN72GzcCOK3MkmEn0SzD0jxiGXXlfTkkyTEIAzw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798311901;
	bh=vd8WXJ9N6rc41OkZuZQWS0wE35CuM8mKnVa/0X4QH68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WWIGMy53doKTBwqT7bh3Cs+c9WzvkbvefF+au/YzqOkFARaet77E0rvtSeaGoLiju
	 K88D3okWW3R68HbfZCyFX3Kn/UvLzvvdNR4ALas+f8B5Elci9fkvGl7kCjArgPJ8ui
	 Uof6JoDqWeAsdHzo9QW3/EekWviGWpz3c2hkefn+4c6RPLgHQau86/XUXlyC6Nbeic
	 dNA2qkT1KavnWuBYJmZgXq1S3rWZAxHaKPCkZf+Cib1auMtOORF5jV1BxkS9h3kulo
	 z3AIF0q0x4B23sS7mVTT3FvDI/NdW87QRfH0L4lWNu3JyEp+rg8SfxEZFcXVN0BnKz
	 HjfxUTZqk1UNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B0F5F40AF5;
	Sat, 26 Dec 2026 19:05:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DD9FB266
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 19:05:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C3D2380AD0
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 19:05:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WzMLOG1wzg1a for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 19:05:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D7E7280AC8
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=prasanth.padarthi10@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=O8b5O2pz
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D7E7280AC8
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 19:04:59 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 9972F847E7; Sat, 26 Dec 2026 20:04:57 +0100 (CET)
Received: from mail-dl1-x122d.google.com (mail-dl1-x122d.google.com
 [IPv6:2607:f8b0:4864:20::122d])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 2FF1B8056B
 for <u-boot@lists.denx.de>; Sat, 26 Dec 2026 20:04:50 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=prasanth.padarthi10@gmail.com
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-1b546061d58so4021492c88.1
 for <u-boot@lists.denx.de>; Sat, 26 Dec 2026 11:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798311888; x=1798916688; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vd8WXJ9N6rc41OkZuZQWS0wE35CuM8mKnVa/0X4QH68=;
 b=O8b5O2pzA14rMuu0ptMjITNHZkc1IaHpdcM328It3eo0r7eif6ZP0YDFcpy7W7BDvn
 0D8VnLmW6AZFF1zUydvMvz0K0P5rTlc5gshs8SztXMUtuegHCgiODtJTJAa0iHpHx6Ep
 Wa1SM0Z/hZNAd5dsZH+wPx/iU2N68XE2KkNGjd62vlbs/Oj/IKLXOyHfn+oHBu8l9Y6Y
 mhDs7h60FWxRDsSFW+kvpfTcnnmIVIEOdd8Tn8sqPlXHUNMzo5jQwvLMLmwaTlDbeL7E
 /CeQh/oXweAu2SMcNlztl5+jyFamE8FYUOZj50UJFeJ/CzUDz030oxtxdfsTCdUkhzxt
 pruA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798311888; x=1798916688;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vd8WXJ9N6rc41OkZuZQWS0wE35CuM8mKnVa/0X4QH68=;
 b=RsGp2cy7uDURqHvbqnMXOfhYfBV24JNql3lPHNeUSW0vCIoMb7ic9zLUaOuZE2xwwq
 Pzg45uqzArygh9Q33nNeucwtXfeHWBplTMSEOqJGlhH170nEA0/ZFCPc+YyN2gv4Cpl5
 fiiwy2XAV6JfcMQfM1I10fBXDmYfessm+8FMtKTuH/tLCQbFnwU0d3XvH4Zke1TGL4wc
 ugHCbw2XG3XxAhfz8XuTJvqGhwuGCJi+pGyvGizljrMNsZo0S/qd+skHi6SsEiWV6X5e
 XBwqLoYRGqbG8UTRAOYAPwLPrG0GExipjsO8T6eObfKGW1Xro2kYOev28EOa/22ZW7WK
 McpA==
X-Gm-Message-State: AB4q+uES0VCfgfi6bWy5Xbm8Gm1sHUHHxAraqY36YdtQ7lxXTKAI6agc
 iG5Pdyy909UoUhSjpkecv6vCZzINiIhtEDwbyuonNjdEewpXlb2IeGmD0FFglg==
X-Gm-Gg: AZFdTZdGlvpXtYYdrMEQpEoQXb1p7UktSz/7/J67qewAkTEbkqBrhWMjDsUlGBdqsJi
 PWbbst07QrnseJXqnT9tR/Ds/fw6ImKy/SpOfxYLBsonGCqOw8axFAA/aCEWhxAMe8lb3naZQbE
 oJJDxF+zQj2udA5l0+Kea2XH+wAQsAA3Td1WyfkmbisVQ++7T3x6A2Wg+9qtXX3V4gjnMhTRAwy
 DtjXXJKNoxVh2+7szSC49Ou3+oXu9mSZsAsKYXJlXgiuXs7PLdPKaiizzVAGUbjvA6oE5z3bXAc
 XYItO+NE0GcykJSMhdZ7TDHaweHQ/6cp1QVLwTJKTqvMkjCUSMy7emdpLqKU3JLDzRQWb+Nku3a
 nzQGAdWRpDfGtSKDrR3LHF3pUi+rHwKd1cTPbUGeD4KG5kJg7iNVKjzmVZ8IFjauxjshCGT9/W3
 VT9eyT6N5iBvXYfG9kdhxV3FLEpEAo9HtVQEfditJ9djnqtrqV91k8xyyixssdvJ9ul0OMivTbP
 HlzTwU32ka/AZ7rBUxB8QceKUOergQ5Dsni9+6B8Kmyv6Wh736eIrrC/OkJcxKPBBFHt8fYZjfd
 MI7bdJNlA13L1/qufZWlXjvqqlQpzBzQMlJ91stKBmt/yceIq6CHGIsMlUNtDr+fqQ==
X-Received: by 2002:a05:7022:b14a:10b0:1c2:a14d:7ebc with SMTP id
 a92af1059eb24-1c9b893ff26mr13772676c88.21.1798311888202; 
 Sat, 26 Dec 2026 11:04:48 -0800 (PST)
Received: from debian.prasanth ([103.177.82.98])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160189a4csm67367006c88.13.2026.12.26.11.04.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:04:47 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: u-boot@lists.denx.de
Cc: trini@konsulko.com, ilias.apalodimas@linaro.org, ryan_chen@aspeedtech.com,
 chiawei_wang@aspeedtech.com, BMC-SW@aspeedtech.com, joel@jms.id.au,
 Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH 2/4] ast2600: lowlevel_init: complete the mailbox store before
 SEV
Date: Sun, 27 Dec 2026 00:33:18 +0530
Message-ID: <20261226190320.179319-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226190320.179319-1-prasanth.padarthi10@gmail.com>
References: <20261226190320.179319-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The primary CPU stores the "mailbox ready" word and then executes SEV
to wake the secondary CPU polling with WFE. Without a barrier the store
is not guaranteed to be observable by the other CPU when the event is
signalled, so it can wake, see the old value and wait again.

Add a DSB between the store and SEV, as the Arm architecture requires
for this sequence.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 arch/arm/mach-aspeed/ast2600/lowlevel_init.S | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-aspeed/ast2600/lowlevel_init.S b/arch/arm/mach-aspeed/ast2600/lowlevel_init.S
index d1c31068685..8a9952b1a65 100644
--- a/arch/arm/mach-aspeed/ast2600/lowlevel_init.S
+++ b/arch/arm/mach-aspeed/ast2600/lowlevel_init.S
@@ -198,6 +198,7 @@ relocate_mailbox_insn:
 	movt	r0, #0xBABE
 	ldr	r1, =SMP_MBOX_FIELD_READY
 	str	r0, [r1]
+	dsb
 	sev
 
 	/* back to arch calling code */
-- 
2.47.3

