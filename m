Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E05606A693
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 12:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Bt025b+z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r74THkx/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A2EB80DC8;
	Tue,  8 Dec 2026 12:49:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c98tfuZMYkMh; Tue,  8 Dec 2026 12:49:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 48D4880D34
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796734157;
	b=rFLo+rDPAWxieppWkcrQzN3XPKyVP5iI+qG/CT5CFl9NxrFv5ts0FHSH8++cwSStRRYE
	 1ItMgEuYMxCdCQSRxaxmJPBwegy2BWboKMBO159i9tHrHC1Z/1n6+VtDMCQV/6V0/855G
	 JV8dQRoPafuDIn8kImppV04gsZc2nYhpzU+5Z6ek1ByB1hmhw0lEVSUFD12XOatQjH3uz
	 PzQl4PaLzKWbjQb+1rT8raYrknY7UuSLBUh7bkOO2uuDAnkFxUovGyEcj47I38pRfjmLK
	 5qvWuxbHXD9UeWQTbDxBjovxKznpfJGA4aLV6ds6Tx9OpaSVUEJHrOKD6ais71Jnv2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796734157;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=voNAr6QJFRSXNIk4OFKysffnvf79WWPP20YjDRPdx44=;
	b=Ugv9NgJEBhwEYtdSTpvXXLT63LR/FyT6sS2ZtItXXvSkM8f4kN0X8lWFtVPabm6brMBf
	 vOb51jgiCQnx6JRmVj7Lv5H0J2m1G5unl/F5lCfwIhfqM9ZUxSd9QVNHmHjLlRoNqrD4s
	 IoJPk7SSBrthOu9CjTMkR27aTKAT27SamIx863HOJJMBl8v6v0kpgfgclW2ctUJYWEZlW
	 gru+hZiY4AWXPRqFZu/nwgrf5YL9UnvonvIprVoPzuT3i6po+kyTSh8kXg3VWj2xwg1AV
	 x2fD//H4IYOoQtkiQuLonr0T7p49p/vn57bw9a02ZmpmSDgqdByFAtCV+Z4oeMymTYw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796734157;
	bh=voNAr6QJFRSXNIk4OFKysffnvf79WWPP20YjDRPdx44=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Bt025b+zCwti42OiC3Zsgq/Mi+iXlrRyJSQ/J5XyFQ6jyppJKgt7OkHMvnc2/xjcj
	 nr64cCiHAmBGCx04uVlnL0mcCN5nHgdX7mnWy0D9DI1dhYD/oEMGM6t+KwIgzcYI0y
	 j4ag8DaZDQHKu8+QHEGr9zOKEy6WwLCglUvvVdrtN0+UJPET0EacqMPPNh3DMcHELH
	 9+BriaAYtFcET5oQ+oABIpnfQHwm68rYYyZhNcxocLnQLXBqfMBjSbKEZKcnZ9dFG2
	 BdSpsQGlP6BI7daz0gC6Q7iER4HH0ycdgaNxKdz8af0Fd9kv0J7/wDhW94T0s6/bBo
	 aHDHXl21Vnsng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 48D4880D34;
	Tue,  8 Dec 2026 12:49:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 30F4037D
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 12:49:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1684140386
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 12:49:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oY5Ega9wMeg3 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 12:49:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3616240340
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=r74THkx/
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3616240340
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 12:49:14 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso506884f8f.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 04:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796734153; x=1797338953;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=voNAr6QJFRSXNIk4OFKysffnvf79WWPP20YjDRPdx44=;
 b=r74THkx/VfFYwpof/RnenBvV6pZt6Ob8meT5qmtswuJXkaqiK1sQ2GYe+NsjDQQXIb
 +m0YqiqdZ6E9NMNtciV5lqfo23FUP/9j/afLwojB3LRyQWFUsOSVYmBSVtxMI8o3KQ7h
 pVKhPf3XtCkE3AkBdwpi7XhuFon9BYTmrvSC71ZXtJULOqykEvg8xOXjbe+CRRj/gnM4
 dLMhwTy5rPjCJWJRALvOyzi4mloYw6mnSxnWy24wkC5ibIbqv4Rnzk/uYtEjnZwlz1/c
 wUONMQAUSkRu0QWRGZkkXgS8kMlvqZs7L0Q2KmwDXRcxCAgqGvrvKYNwUO50CNOWT8uV
 2n1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796734153; x=1797338953;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=voNAr6QJFRSXNIk4OFKysffnvf79WWPP20YjDRPdx44=;
 b=arWSGYHs6DVdsE2l9kdl1Jx9Q3D0Kljvzqq9VvNMgYQ3Y/j4ne46yfJfLu+LWxRZst
 TkcvUFMYR2CDbQbDWgF36h3ASLXX5Q02jBbTWCV0HoTXYxmtpkWcVgFCnknhmVqaMfOc
 SX/wgB6bnK1qJuXd/mBdJyEB5v7Eq1BQa+noB6jw1wIKRbrB6CxipRBf8WW+l0SzlXOQ
 gtHpn7GO7sTf2kyQH0+FVMJqwWU0vePCTgaEH1U7X3P1DJ8fWywD3UFNR/t+yDto6akW
 4/o4paqb6595Wr8DoyaU5e1jwP6P8NPAIQB+uBgV1ER9+XsKQhVZje431Y9lxHPRNYWE
 qHSw==
X-Forwarded-Encrypted: i=1;
 AL+hErGWflLNvIhQizpFML03bcfb8gVBBezs5AMSmN3HgKKQqItQQg2AcA2n39QLFd1eksAL6jYjPok=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH+20wD13Z9ollTuRuUdDgOCji+RkP3NpJOM7y8r+NQPk1UmmqH
 BIH+At8siVktznYD6CchQZwzikYCow228HR0mwGi6prMCoQWBe5DjSJw
X-Gm-Gg: AZFdTZd/woEYwQ4gnv6RSNellH/J6YCm+dVyGGlZGWEnn7OQ7Tky2sW2BBEpQR57dLx
 C5hqhFldYMTxdVWCxcqP/dpEsmqcmn7WK7LS0A0do9nkf1lWf6xJe18wKB/75/eqN6MnXLDDzfS
 hxc/2JXuwX4FGCCbkXqcnAj6OXQusledxSGJspLYCJejnoYqcF7aHvygSQ3VUNM7BgILJd26oCD
 7WqEDyP1XPFwD1ejTAFgaT8mbqf+Jca7Z27bPvrPXvUNy/3cE1mQpVXzlP0edP/9C5QcTnq6xV9
 OBi6A9JMBYUWTJsMrXJxQLdt2xuZo2HBlhEW6Jz4LO/XOmmYhtpl9y37ITtS39O1OTWtv/2dKRe
 avW3vuFBGQxVVfAHRuP0dfwp5WdEjFNChnxsBpF5bjo4Kal0sorb2QTVXDDYnFXbo+O0kvS9hTn
 YzJuJGBudaj5Ewyu2elDkUpj6fjVjzTmcVHo15fD2bhQhHjw4+4rMzmJ8eudaSvBniwU6cnF1Wo
 VjjDtXVdSHbFWJuJP7C3u3aHWgq/ti/4NtXC4EiD5rsapsqA8pJbkGIX8NLCs8s1QCstYqi7O7y
 tU/l8rY8ZF7tuguaLJ2mlnMtAx7MmSHUov0tV6XLeXVU+PGya8onJHW2fesF9hM8XLgL2Imwcn4
 O5H7Y1+EMuXGqvkeR0kQvPfWSPuP8/+qGcmT27kbKndEb
X-Received: by 2002:a05:6000:29c2:b0:4ce:4963:cbdd with SMTP id
 ffacd0b85a97d-4dd7a06fd24mr4121644f8f.5.1796734152506; 
 Tue, 08 Dec 2026 04:49:12 -0800 (PST)
Received: from localhost.localdomain ([196.150.128.42])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8ac3sm29438711f8f.13.2026.12.08.04.49.10
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 04:49:12 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Richard GENOUD <richard.genoud@bootlin.com>
Cc: Joao Marcos Costa <joaomarcos.costa@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] fs/squashfs: Fix reading on big-endian systems
Date: Tue,  8 Dec 2026 14:49:02 +0200
Message-ID: <20261208124902.12285-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <86caa27e-68c0-4432-a232-e017367650b9@bootlin.com>
References: <20261125095537.37979-1-pepe.schlehofer@gmail.com>
 <86caa27e-68c0-4432-a232-e017367650b9@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Richard,

>>  		ret = sqfs_decompress(&ctxt, fragment_block, &dest_len,
>>  				      (void *)fragment  + table_offset,
>> -				      frag_entry.size);
>> +				      le32_to_cpu(frag_entry.size));
>
> While reading your patch, I came to realize that maybe using
> frag_entry.size here isn't right.
> Shouldn't table_size be used instead?

Yes, table_size is the right length there. This path only runs for a
compressed fragment block, so bit 24 is clear and frag_entry.size equals
table_size on a valid image. Bits 25 to 31 are never checked, though.
With a crafted image the decompressor then gets a length larger than
the buffer read from disk and may read past it.

It is not about byte order, so I will send a v2 with this fix as a
separate first patch, with your Reported-by, if it is okay with you.

Thanks,
Josef
