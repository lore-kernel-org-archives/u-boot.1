Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3A4606A31D
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 10:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nlWoKxWV;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=TbhPG8Kd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F18A740A99;
	Sat, 12 Dec 2026 10:09:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2t9hLE8bYslc; Sat, 12 Dec 2026 10:09:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4AB7740AB8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797070140;
	b=A4gSiLkr1enh7H/F5WugmdXRp2DD0L7hgeg2Nr7mgTqw04M5FvlkLLkDZiKxMZB7xuP1
	 fwU3LLHp/vCP9E/9nA04s0NoRvYs5RABlapbtLSNvRstyp1VRsMa/uLikub6XmQJ85bZ5
	 LtwPrGTfVCJpu2c8+QhMTZL+1mmIMfmKdQyVXGVu3QdkEnerDDXele9b4tNcHTkcQK8Hf
	 d9jaRMmNFVjx+FvZyilDjXS4IQp2s5KwG0WvMQpLAgRYFf0/l9yrcJQ02OqzQo1F2wzGw
	 6WO14KnAYyOt4EJS/Po72T2cjfAI69ylwYmnrN7ecfeeglwb7iKtTwboLeftOvb/xrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797070140;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=DK5LJ9FUrin4tqm2dlMPiA7Rt556D3Mwtp2lSXgTa38=;
	b=ZMVrhtfp06pOtPwynSFeHC5Kdovy5+rVC1xqaMZMj7M3qSFcy7OD3FkN+toVz0f+o84d
	 djKfMfHoZWE9wcjdniqudQmHq5ut/5/YkA1DYYmgXxvHatfaQzwHIx7tndAhI/gRyLHwO
	 AFUHp+nYE1CjWE5Nhu7ASHlIQGA7jDMWbnZCsEBm6YiXlpxflrQBapDQNwcGvEQ4v+rIp
	 O62JXhkpU197OqZ18ye64MqYsaazeO/yG9mdR+V2avWAIULGLny0C7I6aDickwRN2N6yo
	 uVEM3LXMAGRxKVdnoWkczm9EjnkSNEDgiuqEHkVt4vTlqagDDka117NOE3u623FtOLQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=ziyao.cc;
	dkim=pass header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=TbhPG8Kd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797070140;
	bh=DK5LJ9FUrin4tqm2dlMPiA7Rt556D3Mwtp2lSXgTa38=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nlWoKxWVIiKU68GAS9+Wov2BS987UuRbhK2H123W+yLYF/38nXelWa5QPox4TJaWV
	 L3vAIBAwcPrM1yGmNquaQXstgnOK8/oucxhgKN3AOGLjCD2ICUQ0sZZHSagzBq0Hsg
	 7GcqoR576iX/O5RtHRUg33/87qboTr2mB9pO4YxAPSfmo+571virgzfQZhbcrXUQbq
	 UvRt8xUPOX5BSm55JHTqjY7L7wyy0skMKAUwWrOzSRGvBiDEdtztvlWW263hyvVRjK
	 eUwj8we3iwKnpSK30/V90wxQjfL4OhvdBFlAT68Ti7y7KEnwihNEybcpsVTlh1JsxY
	 OWncOg3PUgyog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4AB7740AB8;
	Sat, 12 Dec 2026 10:09:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 833FE325
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 10:08:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6998A40AB8
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 10:08:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Eda-X9gOGpAi for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 10:08:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 717E340A99
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256
 header.s=zmail header.b=TbhPG8Kd
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 717E340A99
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 10:08:58 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=TbhPG8KdLRattfz7/g9nt52oRHTfkiWElz/KY9txQ1760wTMIIozFCzhTReNsNYOX+/HXVsJtCaCupn8vIPDOJiuwuTLKWZ1z4KSyvxyIkCrkgUGblTPU9eReURkw89Lp6V/pBkzLf1yMTzFMkZ1ga6k2XxrsWgjAJ7cLH4Cb0g=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=DK5LJ9FUrin4tqm2dlMPiA7Rt556D3Mwtp2lSXgTa38=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797070114626578.4690581005532;
 Sat, 12 Dec 2026 02:08:34 -0800 (PST)
Date: Sat, 12 Dec 2026 10:08:20 +0000
From: Yao Zi <me@ziyao.cc>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>
Cc: Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH 1/1] riscv: remove IMAGE_SCN_ALIGN_1BYTES flag from EFI
 binaries
Message-ID: <ax0dFLdyfg6WLRDI@pie>
References: <20261207214034.36839-1-heinrich.schuchardt@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207214034.36839-1-heinrich.schuchardt@canonical.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.49.42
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:40:34PM +0100, Heinrich Schuchardt wrote:
> IMAGE_SCN_ALIGN_1BYTES should only be used for object files according to
> the PE-COFF specification and not in executables.
> 
> Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>

With

Fixes: 493d1e88b676 ("riscv: Add EFI application infrastructure")

added, looks good to me.

Reviewed-by: Yao Zi <me@ziyao.cc>

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.
