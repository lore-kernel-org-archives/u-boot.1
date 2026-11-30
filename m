Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61348606A31A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 22:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wh4Mmwxo;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=JlZjHU1t
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39B0260758;
	Mon, 30 Nov 2026 22:05:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hJ2fjiygm1_r; Mon, 30 Nov 2026 22:05:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6B01860697
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796076325;
	b=qArLK8f56D6SxyTjmq+8ujSpH3PPZ/rnOhrwLBNdjB4CKx8WSPZ+RfXbYECD+a/I+MMJ
	 dSYDgHWT9dzzDGfTYas6BqDFz6kAfhRZI0rL0sWGVxpVrMiqonL5xqohdQ2lp7ijiLIza
	 g/DDZyQX95BtuA/G4T89lSCUwqaj0/KRX/BUCIGj31kR65uTScIaBm9scez33su4Bx6hX
	 nM30mFSEMtBbFg/bVc2BS+jFGkK4tuAbMu17+7kOaEn8WUCiwx9POgNAyNiyrMGUuLxOE
	 uuugKTrF1yMxAtlOt5HKnqHnFUBzxIKrJ10mABfAo3aJJ1oNDf0lcQGENK+5th4REjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796076325;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=uMKGHzJMT1JVd+W+MiJAIk4j6RfQC1GyaNdsitV9Ruc=;
	b=Iy1Mlm2UQ8GdzjMNcq07orLTMRyPVQfmZm7AeoSJe4gB51uxZ7OIm8o+7Do7lF/mltfZ
	 2ZJojY1E8bE1XzHHoD7en35fmvlr2LrRkPXjgt8RUYN/hhXKLUH0aMO1FSWMsAXD7vAV3
	 Vk1WWsaCyVu/IKJTonvJfciZ6Ab2gyQoqB2/uTtSGF6aRUsHH3681eVUeH0nfuoHS4MtQ
	 1sDU4SunIblIgTYgyUvk8HqpRZjgqKCNZLtYi8d8aYvyUiPwHvFtVMFBLTds3cXBpraKa
	 G4hMrVFQtsbmX5/RpiYZNFKjWld42MYPVXyarsMft4mJtBSAlizmf9Kz2hL25ceS4Ow==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796076325;
	bh=uMKGHzJMT1JVd+W+MiJAIk4j6RfQC1GyaNdsitV9Ruc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wh4MmwxobzvWd/5R1C+KHSONkdZ+EK0+fmaao2wLrm0ML6a1fo+DWa9jiu4aIvUA6
	 EQ3+4PDmmHgx42l7HXIWS4tn91IDrQmLJ2QLpoJHqA2LemoF7IvrwZQEIqFYjfznOF
	 icjFAIpH9HXt/sYF22coxa2+lASvj75pVEdnLG5F5jow7GGumqIfhuO9AAkrEFQhJY
	 bItiTMvej2uaDh/5v0dBtqspJLT6dzT2YpicUlpZ6gC87TPXdGar9OfaFImrKYZ8u0
	 KI30Q8eJqxzMczgVU1poQsszyhaaurLk7aSF5hcagKWyQeKXcd/eYYmmoupOW3rIy7
	 B0rqDSTvUcpWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6B01860697;
	Mon, 30 Nov 2026 22:05:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id AE9AA523
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:05:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 88B7F80F55
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:05:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hd9a_XCc0z1Z for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 22:05:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D864780ED8
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=136.143.169.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=136.143.169.15;
 helo=sender-op-o15.zoho.eu; envelope-from=iav@iav.lv; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256
 header.s=zoho header.b=JlZjHU1t
Received: from sender-op-o15.zoho.eu (sender-op-o15.zoho.eu [136.143.169.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D864780ED8
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:05:20 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=JlZjHU1tiQmTRJUZctpyqybCeK5Ct769HcSy1EyhwCh3/HOGNeBsnxJFIBOgpKNGdGREHUyWjTf3h2Se29Kq1a2M+hGn0+V9ttDl7oYlsbl8dXbRywf29pC+rIQ0iu/jWJT39OJB6PG12KP7uPTd98wxNY0P3gZIUSvI2zYy2B0=;
 c=relaxed/relaxed; s=zoho; d=iav.lv; v=1;
 bh=uMKGHzJMT1JVd+W+MiJAIk4j6RfQC1GyaNdsitV9Ruc=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796076300407115.2093895244451;
 Mon, 30 Nov 2026 23:05:00 +0100 (CET)
Date: Mon, 30 Nov 2026 22:04:59 +0000
From: Igor Velkov <iav@iav.lv>
To: Sean Anderson <sanderson@brivo.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, u-boot-amlogic@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Nick Xie <nick@khadas.com>
Subject: Re: [PATCH] arm: dts: meson-g12b-odroid-n2-u-boot: limit the eMMC to
 40 MHz
Message-ID: <20261201-withdraw-n2-emmc-40mhz-1@iav.lv>
In-Reply-To: <f23ac140-b25e-46c7-a201-5c72103751e0@brivo.com>
References: <20261128-n2-emmc-40mhz-v1-1-fbfa199affdd@iav.lv>
 <f23ac140-b25e-46c7-a201-5c72103751e0@brivo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 9:30 AM, Sean Anderson wrote:
> Reviewed-by: Sean Anderson <sanderson@brivo.com>

Thanks, Sean. Please drop this patch all the same: the eMMC fails at
50 MHz on the input sampling point, not on the clock rate. With input
resampling the N2 and N2+ run 8-bit high speed at 52 MHz, so the
40 MHz limit is not needed. The replacement is "mmc: meson_gx_mmc:
resample and DDR52 for the ODROID-N2 eMMC"
<20261130-n2-emmc-adj-ddr52-v1-0-95dbefeda608@iav.lv>.

--
Igor Velkov <iav@iav.lv>
