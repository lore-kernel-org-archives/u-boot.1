Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F739606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KTbmD2Ko;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=P4yk/Rqu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2482240C16;
	Tue, 15 Dec 2026 14:40:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Ln36UZiAROD; Tue, 15 Dec 2026 14:40:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6C7ED40BC6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797345620;
	b=LX+ZtiyZ6uDoDUkAtp81kWymQl1YtnBQ05JSUrjxg4aZFUJtcrAFk8jCwQPVrJOIDpDP
	 fyQ/LgvSk8RAPr9lwmhJi3BZOJF+7B1onJ/ADnjKiabBmBxYrPRB809I1tkofTfNnREaj
	 sXt6rzbdJTIQlILkybHOHgFERVZR/BUBAyd2GiIPhygD9SyQTIKdJFv7yt2TO9a50+KXa
	 j7lwBvzBHPv9h3BEgSWYJAs7jbI+V0kFPDZh1s9NsVNXIfD4yf0yUSk2zmO9nLfZ0/zuW
	 VgVnzzR25ZDIruzYVggjysWV98A+A1kI3AA2SCVU5+bh4T1Ra9mbFG2GX8Gq8LLYuXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797345620;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9SVSDBtcw9kkiCGoF8D2ntnbf7sYnuUPMKSPntyBE2w=;
	b=MVEh3fc6ogTsTplJwedXtMnT95PN81XfC/bwn/OD2Fw2yEbaAopKSQlLR0yA41D9Td3y
	 L/dHXRgvVNwd7vbQgi7E48zm/5cnho5VBkxQKXHyY0z9Z/bKK+jBUaTgDbP4+GtK0o2z1
	 CqvWLmgErKdVpMpaMVXHNVR4ER6OFYRSSynq3wJAS7tDfjDDXp7J/askrBLmUq1Wswwkc
	 XGsBxjCRRPQ/fQlJDZb2EjBY9PxaoWvKaYbQYHqK1X6i8t6j41wl9b0CgmdfyJelAhncF
	 en7lSFgOERUj9U5iuATSYP6sEba1cxscpw8NR+LxGLvw0g2MB+S9il+grkn5RbVkGdw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="P4yk/Rqu";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797345620;
	bh=9SVSDBtcw9kkiCGoF8D2ntnbf7sYnuUPMKSPntyBE2w=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KTbmD2KoE6B3P+Y/3VCNr7W7GBeu2w6utTBnvEZ7zuQ1Bklw5ChoKFNkV7G14y/I4
	 ybzsTKnN3ZQsqFgfQF4RKTldTLtYVqj3GK48BL1VoPxgssXAsh9pPkkaWTIV0ng31E
	 qrf6fjpxY8NqB41eWhsy59bD9WnyLzdmOarKC+UmgvhRTEzGdKZOZoXbdZCSRMZVPD
	 YPIRf0bQYMSk1J+rsLtbKJ1sljHbt43YXEP11OUKNHmRFkv95PKfui5GLAG9zOrp0/
	 t+19R1RAGbTl3kGrGw5qw3SEuy5TK4me0BkOyai07Gv5PXUfKSPxqQDZ97nwYsnl7f
	 tgeoHkTgvWc0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6C7ED40BC6;
	Tue, 15 Dec 2026 14:40:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 52113D7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:40:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4EC3840BC6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:40:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q93Yu_9_Tesv for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:40:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7392340BA9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::231"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::231; helo=mail-oi1-x231.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=P4yk/Rqu
Received: from mail-oi1-x231.google.com (mail-oi1-x231.google.com
 [IPv6:2607:f8b0:4864:20::231])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7392340BA9
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:40:17 +0000 (UTC)
Received: by mail-oi1-x231.google.com with SMTP id
 5614622812f47-4c5d8c7f326so300436b6e.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797345617; x=1797950417;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9SVSDBtcw9kkiCGoF8D2ntnbf7sYnuUPMKSPntyBE2w=;
 b=P4yk/Rquu6LywuwiuIMI+gkGPmBbSGhpGCwZQSGk0Li65ztwQtldR7B+2acU9S8BJ/
 xjzGN/pCcSU6zcd7veablS5UjOflcNrz/8Hkrp+iafAvJf4xL4Mslj217NzdVkdijUO2
 T5Tusjjz6iZ69D99A39vbXNakaosK2vlB9taxZOlGJ64TyQxv6sbxLp7UUK23oQd9he+
 +1lDI+8QMJGENs8SPemLXz5qVaiHk3AHmZ86bJqcbgm6jgwLQc8Tbqa+/RWs+IH8ntw8
 E6pp6KSHYubUqMZVfSPuElN813eUTjgcAVf7KYT2dNMHC895q0ZcRWzJ/BU6BmRtjN9O
 /ggw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797345617; x=1797950417;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9SVSDBtcw9kkiCGoF8D2ntnbf7sYnuUPMKSPntyBE2w=;
 b=YWLA39+k1fmKop4EkacIDpqU3cBVQ1TPl7fyJL0Hs/M1CCPtCUdTFwt4trb36+B7eI
 TVaX0I9HqSkSxv5ZkRCiDvG3ZU1rFtghhDcl9yEXlMrv+z84LKQAWNexC1gNmlFnL6g4
 Wlvazxc7Kqr5ln8ytmLM++kB7b516oZMvEi4gMV/Fo7dk2cHwnD3AfDz6zCHNxg6G1wk
 HRtukJ9lBY7ah5t8bdo2g+E0T+RLoMF4352O7oilNAArnpo3ONRs/QQWEglI4uBwZ6GN
 SjKGt1L2bh63POKUBA+psVBZYfPaPiWDdABtymTcBq3OtVwuMnBSTyLaBRKVZyydPg79
 TEDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGPs3S3kzudrXjBN7xGy+tgFf+dSa3Y5OStlHFSaeS6smA9u3A42H6MB5t0w/OJN3wpz7ojBn0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+E/2TolZ4+cMOc31BeGyF87k7TyZQNAeMZS1/T3yPaSKiA714a
 tESD3xwXRau90jVHc2SEp6cCPjhBwySHcTJDdHM50ZRrsnPtF4QE6gDaU3GhQdfmw+RbeFI7HmQ
 M1dd6
X-Gm-Gg: AZFdTZfsgwXHeDHc7v8LypG4ZKFWdEHk9OpPYbJw8IOzeG978eACnwAQegNsyg3Loha
 Fb1hYmufnIV6g2VB8oPoSP5ZGncaBCUOswFG2GBmfDxV1NOnI2vaZD+mZJBic8CDH2kLf9Lu1xP
 F8m0nr4dnz68DD1M8NtQDnSS5TA/NUY3SXobNnVq/1V3cXBcdHT1WclFEuiUAUjrB8AXiLXKNj4
 Wd57bqcpqAWzLXxaECS9qy9uxpt+irUVurxxKs4TumM1V/7Z7o15e459UMnRvBIZ7cyZ6cPx/e2
 0HKoOU2NKsNmywO0GzrqHJ+ceYM7h++0xfXPM98/dxqOPlZgr8S1NiXlxlLTAk1mb19E0nOH5h9
 tCUXPAmG44zsg8Gk2WH7tSapS0bBIRhq1N9cFh9C3TeFMOXBouYOWvFD6qr1ew6bk1Uy0QdBi9U
 2aY05oW37NbOCU1mNtYNWnnQx+ZTLHWUZs3eQoPgAs7d0Eye2lpbHpECC3LxZL+rE8jpAmt2mTO
 KgpR2OLOkw67DMRdyKKMLvOES7AjAa7oA4OMR6h7GzZq7wEvlnZ159jD4V5RK7a5CNGcFBYIu1C
 jwt+7VX3Dwzhje/3IsFS/Bv0zZA4o3ztRma27ONgXcdCIQ6rqZdwt49FmLdzKz4B78qfisIO++/
 SdqpkdtzDcWwmSj/uxbxb66/8
X-Received: by 2002:a05:6808:c213:b0:56a:dc07:f218 with SMTP id
 5614622812f47-57fedbb0740mr9811430b6e.20.1797345616598; 
 Tue, 15 Dec 2026 06:40:16 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:aace:f8aa:bd9a:c085?
 ([2600:8803:e7e4:500:aace:f8aa:bd9a:c085])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm1366681b6e.1.2026.12.15.06.40.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 06:40:16 -0800 (PST)
Message-ID: <b2ffedea-8113-4736-8fc8-b0b5548a87ce@baylibre.com>
Date: Tue, 15 Dec 2026 08:40:15 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] test/py, buildman: Update filelock package version
To: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
References: <20261210153013.2975022-1-trini@konsulko.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261210153013.2975022-1-trini@konsulko.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 9:30 AM, Tom Rini wrote:
> The GitHub dependabot tool has reported 10 moderate and 50 low priority
> vulnerabilities with this package. Update to the latest version as the
> package once again.
> 
> Reported-by: GitHub dependabot
> Signed-off-by: Tom Rini <trini@konsulko.com>
> ---
> I do wonder, if for the few places we use filelock here, if there's not
> some python standard functionality we could use instead.

I had a look at this. In one place, we might be able to reorder things so
it isn't needed. For the buildman parallelization though, we need it for
cross-platform support. If we don't care about running buildman on Windows
we could use fcntl from the standard library.

> 
> Cc: David Lechner <dlechner@baylibre.com>
