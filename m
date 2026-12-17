Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8481606A32D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lkuHK330;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqGVuANf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 940E260B8F;
	Thu, 17 Dec 2026 08:29:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6VtRudsTC4qg; Thu, 17 Dec 2026 08:29:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E5F4B60B02
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797496179;
	b=Ds/+6ij6pR6C5o1y1gapURyja3oTAUdb320nbP8TXP4k5qItvEmEdKa2BhrXQvOqPP3H
	 7qqoZFgZzpqUTc8Qh2LXOH949oeKTtfZypxB78xTBeJE4amq7NitzJjB1EMdiY5yUfu/Y
	 wZiOgFRf1OEutRBUE6a5C05bKLmApM5kpe3hHr2mO2SoEE/O2hPDHUoUFYRRgaoWqSeCD
	 inpwguBzkbLNqJsJQMbUcxnssNtDo+B/NQuRvQQE+x6UofH4tyM89BUFb4a61bM/g0xnk
	 Jfio6ZlW8dk7SvkYWQwX18yAZBQYBC6aQKGa/BZ3CoKTCTiKiXTSF9TH9CRogH5Z/mg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496179;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PMRbrqWnshs99Tx2d6A/qW86qFp6Desmla19olg/gO0=;
	b=j2eb/R9xKQbm/bv1S2ybj8DLqlrNGCt7L/hq3dFAp0/KMDlsGzAWTlEORx5oBsdJMd/F
	 0m5wZEqgrZcDtSF4b3Ij5zKYmq78s8NgMBHvVZgeSs9daRywDfSyAqhxsRyby4xiWjYSG
	 +nZduVdba3jue9f178bFNse15oWrcOQsffY3jp9Fv///3OXzuDPJW/mCAHBErVASP53Em
	 I1dDdFBq/CzpPRounzSvlJQ83BOVrDHQ66wpp57Fn3Qf5fvvj1rldMmabKvrMQauYaqD8
	 kSRGY9WiCcc7+nERl0IDLwRmnZ0iiHwbiuAHYochtQMG9eHov5ELP/BrquzTq+KARpQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797496179;
	bh=PMRbrqWnshs99Tx2d6A/qW86qFp6Desmla19olg/gO0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lkuHK330XdJ132FfyCAoIClZnDsJJWjwX9x5aMb1oYIzewMmw1xzXIuL5POIJyzae
	 L5FW1CxuPbjNzeKNMgoxMq8aWaUyaZV91ni1hqltBo5Y1Bu3MWbEai3GFo16zwrDo9
	 YxSFyQCsWCQ4m7po/EkGDsSgyL1eL8BGweTyXDbrdbpbyNfXdOusrQBHYMpLPfcMl4
	 CvxDF8VIflS8p6TV+yTUdV3/PilSZw3zfXlUC5B5wkPo1X2SWPLIdXunMk6qBarStE
	 Ex5cKayXSRzwwdMJM0tW36F6HcJifqrqseAdi4DtqyCkRyX2+JmolBwBO4RdZh0gvU
	 keUa6fT4wc2cA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E5F4B60B02;
	Thu, 17 Dec 2026 08:29:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BC83D75E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9E1C8820D6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xA8umE5IZywP for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:29:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 04EAA820C2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=NqGVuANf
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 04EAA820C2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 803A9611B9;
 Thu, 17 Dec 2026 08:29:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DDF31F00936;
 Thu, 17 Dec 2026 08:29:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496175;
 bh=PMRbrqWnshs99Tx2d6A/qW86qFp6Desmla19olg/gO0=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=NqGVuANfdDjcKcmiRK3YeP9/uL1oPzPrySOMqXR+ZEH6To/bnFdS2mizLfVJ37GAw
 pZDgQwMyjVSNFlDZBGD47DWfn0HOTgu7OwDgZzQhotx8HZr7RHD0GC0co5XtC+2thj
 wNQBJGXnENt5L0x2lgI+ejBKuFiqvmDoC8Mb279upPsId4rqDyDDmpHzShtqrS0x/J
 YvGRVzjpL4kPuazcNN2axuP490OsQKnxvqGh2iPujyymfxV1G4sd09RcUZXXP+Og4y
 jVSyJXjjz5Fo+nsfRReY+WKKWkHI1smoZwwtMAV0anA9o8MUQG8BeeMAhaKDoyGNeA
 FMpwBeEtQjgBg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v12 7/7] doc: qualcomm: Add snagboot mode documentation
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io, 
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Tien Fong Chee <tien.fong.chee@altera.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Simon Glass <sjg@chromium.org>, 
 Hongyang Zhao <hongyang.zhao@thundersoft.com>, 
 Linus Walleij <linusw@kernel.org>
In-Reply-To: <20261202-snagboot-v12-7-ecff58506766@oss.qualcomm.com>
References: <20261202-snagboot-v12-0-ecff58506766@oss.qualcomm.com>
 <20261202-snagboot-v12-7-ecff58506766@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:58:44 +0530
Message-Id: <179749612461.26825.12008448472715460589.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=437;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=Zmo3t7Dx9BbOeUra21VbNCG5sdZFBYDOKdiHPfv4VRI=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV5zraXI5XvatzYN8fa5nLAZPU5U6JKO2/wPjH0uLub
 H8Z65WaHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjCR00cZ/sfHrzmzSXhP/GLG
 mqm/tGLLBOTqNXfx6RyVu5a88Vep9X5GhlP7lzQW1zFNF9p0p/vZ6aTb3ydrXM3qe/jBUfCl444
 8dg4A
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Document how to build and sign U-Boot for snagboot mode on Qualcomm
> platforms, using Lemans-EVK (also known as IQ9075) as the example, and
> how to add a snagboot defconfig for another board using the
> qcom-snagboot.config fragment.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
