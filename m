Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28B7606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 06:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gok94ptr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnBhV4vJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A522B404A1;
	Wed, 30 Dec 2026 06:22:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zYLt_P2B1rED; Wed, 30 Dec 2026 06:22:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C4577403E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798611767;
	b=hQE2bgL862WQpz9l+SPLbx15OcEA6jc/wyPkiSHUyODHmOHzkDC0/NzqiAN/TWndg2On
	 QONnhDm+fTF2qPxgu9Pn3tfPAfcxfcja+JsLwc17Kx013Bu32R/PVAfgRVu7n6jQNQKzc
	 P7M6lPhRFu7iDYMg7yAoHcefUdbbvP7a1cyIYnsPE3T4ufWLeQKmcF2oTb2RDnVSKRDde
	 6AlJts4EWEFIPebEiGxn/yhwB7Vr8LladjJjYBeTZ7VqU5QO6zOlMhJhNICBdC3vt1i4b
	 SbLFyYLSbGsJea47rrkDSG/EBDWyHfMP9YcKS0hixL2aY4tNj2HEX0pm/rNL3Ec9UhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798611767;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LGGP1POloa9ONnHvfxy4LYvAhNNw2m0Ia1HWDO9qIjk=;
	b=ELkdTuFkfbP8sfqD5D86BuGNd7ER6M6vFpnKJxblcnypsila4itA3zwQRRY86U5s+DSS
	 DBQIhunHmVhD8IaxEyhrViGgX/cfrD/OUZRL5y6FjhVAeyzOsYn/uk90axXmquO5g0vkN
	 vPXP79EEe3UW0xq+DxSjUkalxy9cVhX+6ZPacYJgvfpjAI50WPMcuNjivg7G9+YzJDkc2
	 8xhr7LgItc6dKU42cW13+eI9EhJSrlLX6B+ExaKd722zsf8jfhSYuhXR7keG7ufIrOUYg
	 J+/MBbZtG9ng3GlbnuatdlJUG2Q+rTrPr49KS8J6BZZOfnQYqsB7tCHLZzbzJeKb9dA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798611767;
	bh=LGGP1POloa9ONnHvfxy4LYvAhNNw2m0Ia1HWDO9qIjk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gok94ptrpzA5FueA7X7p5U+z8DVwaOBrq32xil4weGVAe4jnPXxxW2CJiYRospfvT
	 yT5Z0do6gS5D1TJ0TB58Bw5+sxbSt5nOZe07AErLu7a13FNDuI7btvJSLOowQKOAGU
	 oNByVykcAE4PrzlyQeVs2kknOjbwbpqdf5nkzNIK4D6wTQdJMc+7gK9cDBc+sQYDQd
	 CNEKYNzdmkFnseBxLBAobWJENTj16vyO47prztfblfoawdW+PgHatc5X52B+XaqDdC
	 wmTuFglGZJ9p9PWA5DnR74OPLOgtQX0oAuFy+Py20na5PgYzmqkZyLokAD3KtOCKEr
	 V9oCZC2V2AOew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C4577403E1;
	Wed, 30 Dec 2026 06:22:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 446493F3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 06:22:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 299F38085F
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 06:22:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FCCY83BpcQJ9 for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 06:22:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4F3FB80741
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=fnBhV4vJ
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4F3FB80741
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 06:22:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 51A8343CEE;
 Wed, 30 Dec 2026 06:22:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D82321F000DA;
 Wed, 30 Dec 2026 06:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798611765;
 bh=LGGP1POloa9ONnHvfxy4LYvAhNNw2m0Ia1HWDO9qIjk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=fnBhV4vJcPbluzJ/0rgBOsaVuYYFx16p9WnzGHWp+F+ImSZvDVyN7tNZeMzxrpgYI
 tgyRvLN4LAEO39McpKgCVDLi9pFdzDBaC/OBovXmwyiDZ2CvMaIEOmUUFO0gU/7j8w
 t6t70lJsjOKPkezmh/gpG3KcsCRhFnkFOEJcfASfKQM02H8IHlnCDe0S4U3Uml6hzG
 emuVLgfTKAESVio5mi1Xl3prHGidIICMZs7hWXY1alXkhg95SO4tRjcViBxdbTmbey
 MMNZisTvlAOocQEBpiCyXxMvnGOL6YHu6/EOSS6wdMD+ksCGu8MSbK/uF391Ta8CX8
 di3bCv5mPFadg==
Date: Wed, 30 Dec 2026 06:22:42 +0000
From: Yixun Lan <dlan@kernel.org>
To: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
Cc: Eric Chung <eric.chung@riscstar.com>, E Shattow <e@freeshell.de>,
 Tom Rini <trini@konsulko.com>, Leo Liang <leo.liang@sifive.com>,
 Tim Ouyang <tim609@andestech.com>, Yao Zi <me@ziyao.cc>,
 Guodong Xu <guodong.xu@linux.dev>,
 Raymond Mao <raymond.mao@riscstar.com>, u-boot-spacemit@groups.io,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v2] spacemit: k1: add Milk-V Jupiter
Message-ID: <20261230062242-GKC22052@kernel.org>
References: <20261226043802.525206-1-alan.tseng.cs@gmail.com>
 <20261226044240.531354-1-alan.tseng.cs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261226044240.531354-1-alan.tseng.cs@gmail.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hung-Chun,

On 12:42 Sat 26 Dec     , Hung-Chun Tseng wrote:
> Hi Yixun, E,
> 
> A correction to the notes in this patch and to my reply on v1 today: I
> wrote that I had not sent the bootph-pre-ram nodes to Linux yet. That
> is wrong, sorry for the confusion. Yixun already applied that series,
> and it is now in mainline Linux:
> 
> bfce125f1a9d ("riscv: dts: spacemit: k1: mark boot-critical SoC nodes bootph-pre-ram")
> bbc743e6ff16 ("riscv: dts: spacemit: mark K1 board boot devices bootph-pre-ram")
> 
> https://lore.kernel.org/all/20261024092558.143621-1-alan.tseng.cs@gmail.com/
> 
> These commits cover all the bootph-pre-ram tags in this patch. They are
> not in U-Boot's dts/upstream on next yet, so v2 still needs its own
> copies for now. Once dts/upstream has them, the tags can be dropped
> from the u-boot.dtsi.
> 
> Yixun, is v2 fine as it is, or would you like a v3 with the note fixed?
> 
No worry, I will fix it, thanks

-- 
Yixun Lan (dlan)
