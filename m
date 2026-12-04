Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F008A606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 22:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=URuQBJo5;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=bEQajTJY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C544A83C6C;
	Fri,  4 Dec 2026 22:19:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k-DnZW0s6QIA; Fri,  4 Dec 2026 22:19:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1E9EB83C66
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796422766;
	b=gYS7xJvk6evVVvDM0HxP/ev2B6gnX8eRx8nB9Ex/4J9LD5AWIr+3iaYmLSqE+bDmIVPQ
	 13d3t/jK8pp3sOINIhdOnkkaa7PvnO+OI5hwpCVuO1oTIr8lsFVJtZOY36Yge4PHlOJ3q
	 wNuhszSXvDRAGS8hPoRIRjLmqkzXE9wz29hiU0qjEc554lptY4wmoXfW+9vIPDvS+ApSc
	 7R0xm6/W9Ch0S/yuDvTYoYljk9aiJ+To0Ym2tj+GiXWd+nz+EmSzmm9oNjhRazpj+6uBH
	 /9guE7TVt8Z2FFMB5VhffYvUXIGAgg0wZirpmJ3DU2by3Wh1T0TOUr1BmM5lnCOWKoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422766;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:In-Reply-To:References:Subject:Message-Id:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4QrC0C7eenfs/twxh/pdjTwDR1IFO62mlmi/NsWtohk=;
	b=dpjCpZjtOLu90gY3YIKLVRZ7/anid8lFCLxJZzRhdVkMGVIVll8NMa4HALj/sK8XPLVS
	 BABN0QNY9N58xWXW9zNvle1ruAgirAFo1u1d1PqwyWeB94tmZ+HScmVOZ3/JRlyburBCt
	 QlaXoZ3Dzr7bgK63p4OZwcx+lwJckBQ+Xol43q3FU3Zmua1JpaV5vVdC4dYVC3A7Ka0h6
	 TsSSMKty3qdZF91LSVaz/LLAy/wnj0ltGIDDOhc5h9oqacshkwVWxi3P580RKdulvm/Uq
	 uXCFevKa0AZ38XiNyHef/LIT65/+ghe7IiWWzDFGxLMVNBMvVo4DBVozVmN8vaiAqTg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=bEQajTJY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796422766;
	bh=4QrC0C7eenfs/twxh/pdjTwDR1IFO62mlmi/NsWtohk=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=URuQBJo5tYFWpUPLd308KrJ++vLu/J1v9SCaNjEBdtOk3O3+10Srdk+5P0vJd3HBI
	 vfSdNDbcJ9CCH8BmZm48IMNmq38NdysZaqNS3q4SzyOZTWdP8jw/AW/6VF9jEAVJDF
	 NRO+P20nk9Yiwc100htQceZWb0rkeNDjyyRdD9HVvwDuyNo3kW4Y8rY8276eWJ4FDg
	 ZqJCwHwIgsFyFLUsSz6kTLy5XT6jpRgobv8/Th+DqB+sQhF2XSB3E0Em5DxT048hVu
	 n6ETLCl+wNuhbCgyiGvxEAmCl09blv+I98zzXJSwTpuCOAwNBrXVw63gpnJlGNJnac
	 hxriuYMMk3HFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1E9EB83C66;
	Fri,  4 Dec 2026 22:19:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id F0D0E9BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E16CB83C61
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0cB2s7KuTB0T for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 22:19:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2E78F83C56
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::230"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::230; helo=mail-oi1-x230.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=bEQajTJY
Received: from mail-oi1-x230.google.com (mail-oi1-x230.google.com
 [IPv6:2607:f8b0:4864:20::230])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2E78F83C56
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:22 +0000 (UTC)
Received: by mail-oi1-x230.google.com with SMTP id
 5614622812f47-4ab8cb2a6e4so844115b6e.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 14:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796422762; x=1797027562;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4QrC0C7eenfs/twxh/pdjTwDR1IFO62mlmi/NsWtohk=;
 b=bEQajTJYGLce5uJHRuoKQ0hPgmr2EJQMQWg7mROeKWEhZDbjtPe1DBfBAOxYFSQa+m
 h4HewOQvKwFieL1UTl1kA6KgqC/0ykC1fjfmpo3710k/rQiqVFyiwox/JxovNLRl7Bww
 NgNv/eFAc64VRRTtBmNuteO8TkNVYhBmGiUdI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796422762; x=1797027562;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4QrC0C7eenfs/twxh/pdjTwDR1IFO62mlmi/NsWtohk=;
 b=bqBk7eZIs8WezHozh1aMO7JiZ6giH+h0IGE7rKfZ3jovnkRIHON3tjzQ3zUCE/fb6f
 pK232+lMroF/WymA8jyF3GUwfibRjabNcofx8NvhRNrB678TOe8Pg3CkEohgq0KjCVmv
 zrmXETZ/5zOpvF31RcIs+D9bNb+2J53sE8a9tqPVAyfHaVM6XzT6knt0HrZCONgIOdOQ
 TKj+JBldyK/Shwzq+JpANWvqeTNdjzY9k18BTvo3GJ4vOefg3Z4t+fpxCtMulmVoh02a
 voPTdDlBU+sOuFGlJa3KgwzMEetf0aZHk/WZMCKsCCr2otxEuW3J1ZoP5v99PkmXYQhi
 jNog==
X-Gm-Message-State: APuU4Z+8xk44sQvlZVEZrOoNVWhZP/ycAotR6kZct7eP/AzoC26Dj6zK
 S4ITZzBahaoMBC5tMcXIDQbpQuruBYSvBlrSdNFIxhpiAc9atATX0JcXMZ+BkpC6n5cP1/hBVCw
 o+sSFctCNby5f
X-Gm-Gg: AZFdTZcEWk17Lqqdy47ie1ITxjdP5ltBq8PNEzOev5FSx6Z28SNSzqmchmzprP3vXX5
 TVEmpAX5mv3InjzzacOPPcwYR5KhnFg7qk9R0g8Ecy+PBjs2uxZh8KTxRyBU9QTTciq23Q+uwSn
 fWad9zJr4vXawOwXV/nH87q/7ehK7OhNa2nmrCvoz5YoLivRoDi4A/tRhwT0ofx1i4VnvDmfUE8
 5nLAVc6ULLYknQEGJ16hMMMlafaImeuIexzGFT2pD3v5aDp8sMTv2jqUKIY6utVgnPZ0IFmIPdW
 6FIRIdjnyVN5DE2kn9/OhoL8qFuVM/bk83eL+1+GZqf8BsnyFQqnQ4YUwvrST0hS8ffCBxeCc5h
 UwZ4JB+jDu8EqGMww89b5Y/A241ENvq+ZX2PxYAiCNYVyaEkw3H7PXnmvFwf+pxZ60BsLkJY6eT
 5EApgi3LFwX7ba6GBczMDOVu9bSdh7pM0ewinaKn5dv9Cty16sdLMnY0Abp8XzqPL/rl6dfBJue
 KD5UPvDy2u2ly0LUqw5ZRjhX60RSgvgwd9C02U8SnpyAoNN4c6d/MS6IeDp+618/y4tHi+nE2UA
 Lx7dWbOjF20UyNHIzZEcA6os4CONtxcToVjxQ4LYhsnhqWLcb4Gtdxccwsa27kheztCSxpvBsKf
 OhXPDni/H8x/ySybJH9Q14jq7OvDTmHOpxv893P7cLLUc1Y/QyDF+1xpAAyqvINs69ptfxOoFQ/
 OucKDBlET26edAfW/x6J6+iNdRl9Sthw==
X-Received: by 2002:a05:6808:198d:b0:567:f627:67f9 with SMTP id
 5614622812f47-57f203ec470mr4149718b6e.5.1796422761885; 
 Fri, 04 Dec 2026 14:19:21 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c0c702dcsm2344048fac.13.2026.12.04.14.19.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 14:19:21 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
In-Reply-To: <20261116174242.3488252-1-marek.vasut+renesas@mailbox.org>
References: <20261116174242.3488252-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] reset: ti: Constify driver ops
Message-Id: <179642276085.2436782.1607901442311248076.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 16:19:20 -0600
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

On Mon, 16 Nov 2026 18:42:39 +0100, Marek Vasut wrote:

> Set the ops structure as static const. The structure is not accessible
> from outside of this driver and is not going to be modified at runtime.
> 
> 

Applied to u-boot/next, thanks!

[1/1] reset: ti: Constify driver ops
      commit: 3b508f904709c2e5334fae7f94aa19b6cf3ec809
-- 
Tom


