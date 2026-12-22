Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D722A606A333
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 17:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZsLm/Hj+;
	dkim=pass (1024-bit key, unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=PH87HCmB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A7DFC6078F;
	Tue, 22 Dec 2026 17:59:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VCA6LCc3gEYP; Tue, 22 Dec 2026 17:59:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 11BFA60816
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797962357;
	b=CFsN4kER9YalcejkzUKR6dVBOwO4kHkooDBwO62wyg93WnZnErUL+9zGSWopKynHi+WK
	 +KFFSlaLCDJ2HQpHHquSBwFnHwxPrMgGivwYAEJougWMYyT7hqm5uy+5TtsrZQXHnU4de
	 l6UISztyJVp7+2fpkQHqDBwtYV/AxSs01TenRxZcItdPQDCC89y76V5TQ+qozQtbQjtgW
	 +EJbqsoX8EoPTXKVjeJsjUMGp2XW7OC1vU6ghpv/l+YxVwyuTOkF4r9q9t+3ng5LCzIvB
	 vklpZRr25TwUCzw/VXLEB602EMXA9vqkyx/zgAnciyPhwLdo1OTk0FxVN8mywS9l3TA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797962357;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MLus06+eSpquBUoXCZ5KecemaYHR3ZCdbmD6lO2MWmY=;
	b=bWTfJCeZx6z7+hyoVkZKv7yzoN8PtSJC/jMVwfd50ks31ndKh98Ughz31UbLl2NWvuJB
	 EoKEK3RJ4UIQLiW5EGuxKZLhKOxg9xRtgvl6aXL29WsnciCnPYpSNgIkc9ZfDKKH78T9k
	 Sbv62+CifPFqpT/JgohOhSTQte8/AYTzJypIrC2N16Upj/jWGVcS2HpWuUkztgqcYsGQA
	 t76iDRGLsNJK83NEz1Zbxmjqy3S96vHRJDw/Ji8zuXk5G7wYYNsKw8Q/8j6CbG/gxdubH
	 w1Rym4u4AFsEixycpTd7rCSS65rFVJDLxF9ea2yPK5VDAB5fIkEyHRGf8BrJjQgyIfQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=ziyao.cc;
	dkim=pass header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=PH87HCmB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797962357;
	bh=MLus06+eSpquBUoXCZ5KecemaYHR3ZCdbmD6lO2MWmY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZsLm/Hj+qLSSpP2XbDpnaDITq+3gs1lMlY5jBso4V7rBxU9vk4DqAy3MqZbAdidFN
	 sA5xbAA93xZmlie0xZAbAWozxo3CKccOzSQ7dVkU0uA7vBUnv9nqP4nrZETRJV94rH
	 1BxnlYq3400HF1exGJNpOWXSBNUXKztMlBNbIjkmDkuOEqT00X0HvLaVnrCxoFCCfP
	 Ls9/noR5yskfHSvYxYyiE2Wpp1DSXNKkF2qoCpvadzjM6OWR6dHPVsRgULs5lbVXCg
	 Y4KfPxfrdU79R8bVHM78cvUbT5OpSxGnpRBOyFEmd8D9sXDelbDH8jeRiuROCvaTep
	 eH4WQzSV2Dscg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 11BFA60816;
	Tue, 22 Dec 2026 17:59:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C750352
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 17:59:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 19F7A60816
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 17:59:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r9DkrmhvQen3 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 17:59:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 42B2F6078F
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256
 header.s=zmail header.b=PH87HCmB
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 42B2F6078F
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 17:59:13 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=PH87HCmBXGR+9WW3zUcUwuBxuQPjPU4G0VDmoNzvw7kzE60vDci3vXh15pDk5Bo4iP+EBei8Z8DfaW4JUb2Sq0LX8v93zHaTb1EXMVFV7ocT3VYCGkO2uyTiY4KTZGnglLqEhUe5lSgHUlozCwuikRKbb7MjHYOHkFco+vxR8+U=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=MLus06+eSpquBUoXCZ5KecemaYHR3ZCdbmD6lO2MWmY=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797962337170297.0244637941621;
 Tue, 22 Dec 2026 09:58:57 -0800 (PST)
Date: Tue, 22 Dec 2026 17:58:44 +0000
From: Yao Zi <me@ziyao.cc>
To: marouene.boubakri@oss.nxp.com, Tom Rini <trini@konsulko.com>
Cc: Leo Liang <leo.liang@sifive.com>, Tim Ouyang <tim609@andestech.com>,
 Yao Zi <me@ziyao.cc>, Raymond Mao <raymondmaoca@gmail.com>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] MAINTAINERS: add OpenHW CORE-V custodian
Message-ID: <ayq6VM8nvWpYWbR5@pie>
References: <20261218182826.1050614-1-marouene.boubakri@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218182826.1050614-1-marouene.boubakri@oss.nxp.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.951.36
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:28:26PM +0100, marouene.boubakri@oss.nxp.com wrote:
> From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
> 
> Add a custodian entry and git tree for the OpenHW Group CORE-V cores,
> starting with CVA6 and leaving room for the other cores of the family.
> 
> I upstream CVA6 support in OP-TEE, Linux and U-Boot and test it on the
> Digilent Genesys 2. I will review and test CORE-V patches and send pull
> requests from this tree, which takes them off the RISC-V maintainers'
> queue.
> 
> Signed-off-by: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
> ---
> Tom, this is a request for a custodian tree; the tree name above is a
> proposal. If you agree, I also need the repository created and
> maintainer access to the U-Boot project on patchwork.
> 
> The paths are added by "riscv: add OpenHW Group CVA6 APU on Digilent
> Genesys 2" (v5, reviewed by Raymond Mao), which I would send as the
> first pull request from this tree.
> 
> Leo, Tim, Yao Zi: Cc'd as RISC-V maintainers and reviewer. This takes
> CORE-V patches off your queue; please ack or object.

Thanks, I'm personally OK with it.

Reviewed-by: Yao Zi <me@ziyao.cc>

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.
