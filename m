Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D01C606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZvFd7O3Q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFXohzHy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D80D760B1F;
	Thu, 17 Dec 2026 07:39:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yhp4vVLXJPPK; Thu, 17 Dec 2026 07:39:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3105660B42
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797493158;
	b=mcmIF5ZgtPr5jfbmfA2U2uQ5fWmkeu9dhFj3kAgP7XyXYrRGiXOn/FiB6ObbLEPFIg7e
	 icl7rs59xeLZJlsgDBfd+cYy2JQC5Vt1+rEi6yLvZgvSMz/oTrcI2hzSmJpwvRxYiQsDY
	 w3JGqeBP44FybqlPr9lR/hmFh5pH4dv2iix0bo72FL9YBtdC7J+AYMwNE8zJ1LZXd45G7
	 0r/5E71tt0m2gPBRVcIUOtesBdPEpWugjKU7hH6rB5W5r1GKTTl6V9/7Ycwb8JGBw/5Kj
	 SfRJrgfCIBUYR685FofcONZroMN4aE3awpYxvDU3ys8TVLUthU5bJGhGAEaacqEPnBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493158;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qD8y7ckMS75WPQqky9PA7JGvJ0dr3Z+YdBYN3O2vqL8=;
	b=F7E0nKWdM0+XaUf/KXhUVCXvTG0HKh12l6569z58r7NmlU1HkaOE+ae4UYctwNMjdUMn
	 Q1Ohe8N62u1tl+1Gq2dVSSHqii4Xqo8B69/p7EVjAOWlnUztBWcxfhjLCA6voAfWAVw/h
	 aM0Fis2ZRxAsfVJzHVazPS5HcQAzfgin+V0/ehO3wYdglhWGsbGAOpqRuGSycFi3vIdOX
	 OnuUr8HiAve3UaXnEPDMmjE2AR/3Xn/pVEkp/i2/mVCMhAZMRrQagR1tVpwAYyOApYBbJ
	 7o57OiS6MTgFXOEpbd2A+TFmrAY0XDNf1MgLsUILi7kymLzmPIc2GLVwhQDvz11yu+Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797493158;
	bh=qD8y7ckMS75WPQqky9PA7JGvJ0dr3Z+YdBYN3O2vqL8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZvFd7O3QzeUW/rmjs1q8G2WfSCKaUxi7QOGZA2pz0g5MTjHp+fSxCM8lXQXoZBba9
	 yo4D/3808dENeiRgGyHA7mnxCdunbPFI/wXmqRSKXpAB1VwZti6BEWregm11zBP4jk
	 BSD/g57X9P2pe11meqPSP/2WHrhAkWJoQnMzg+eNyfokChagZoa0oWr8v9FXLgIW/Y
	 gysZnTDPuqynWV8HRuEdE8GFLU0BEAH/rE8Y/iim6/1mqUbb2iP/aNCncdmU1r/363
	 76du1dLbz+Nvw9Wxcs59vUHMpRNYR+U8cvM8F3VXQQWDe6DfBdztt5bkcEulbPEgaw
	 uGw6wx8d5sGUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3105660B42;
	Thu, 17 Dec 2026 07:39:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7319B25C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:39:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6483F40201
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:39:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oivKXwnVvWeI for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:39:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 92CDA400BA
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=dFXohzHy
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 92CDA400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:39:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5445342A2E;
 Thu, 17 Dec 2026 07:39:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCB631F01564;
 Thu, 17 Dec 2026 07:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797493155;
 bh=qD8y7ckMS75WPQqky9PA7JGvJ0dr3Z+YdBYN3O2vqL8=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=dFXohzHyfRKUhRXdCgR6B2VfQA+51SLu8ah5Jz8e/16GaRSOUTe3IFiyirl5B4pxz
 8Hga0oJoeTtFR9rYbE8sNfcvHG6IjKUfYTPlIpWZ8sr68Q/bbE1WRTM/U3pDTRBroq
 9cS9Zo6hUeS3rmp5hQWg6UT6ZQUZyf5FdcW8IkCHPbONc65CNX/ZRCaAh/j4i1C45b
 1VKYXUFGKtbuTo5UUcSC3R48AoglNW85MwI4rd5XiYN9exn6lvH/2gbGTLnrfKOOca
 ZwfpbSPir8OhvGkfPzZGpWb5IMjuLcgXflqEZN+k/qeipPfIx9eq1Vid0c5oAIfbtQ
 216ngO/U/021Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] board: qualcomm: add Moto G10 configuration and boot
 instructions
From: Sumit Garg <sumit.garg@kernel.org>
To: Michael McAllister <me@michaelmcallister.org>
Cc: u-boot@lists.u-boot-project.org, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io
In-Reply-To: <179415866631.52076.3385909914110437826.uboot-capri@michaelmcallister.org>
References: <179415866631.52076.3385909914110437826.uboot-capri@michaelmcallister.org>
Date: Thu, 17 Dec 2026 13:09:08 +0530
Message-Id: <179749314848.26825.12730421376712186685.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1328;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=mtKDPWNKCXZ8AIn3BD6ikGPBw9OVNWKhh5y14Htgu3k=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVJy4oO3aKQ3XtgnvbldVUQ1h7liv/22Z6vrfN/4ZW+
 W+bsE8rOkpZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAiW1czMvy/vetv06W9J8K2
 /TBqPBp64ETVnyWLX+YHXdm7WVn/9YoORoa/LK/arQ4t9pvwMLdjwgm2lcznDz2ZESMR/Vr02YS
 ikiQ+AA==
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Select the Capri device tree and ARM64 load offset. Document header-v3
> packaging alongside the other Qualcomm phones.
> 
> Signed-off-by: Michael McAllister <me@michaelmcallister.org>
>
> diff --git a/board/qualcomm/motorola-capri.config b/board/qualcomm/motorola-capri.config
> new file mode 100644
> index 00000000000..e2300db8833
> --- /dev/null
> +++ b/board/qualcomm/motorola-capri.config
> @@ -0,0 +1,3 @@
> +# Motorola Moto G10 (capri), chainloaded by the stock Android bootloader.
> +CONFIG_DEFAULT_DEVICE_TREE="qcom/sm4250-motorola-capri"

This DT isn't present in dts/upstream (nor in mainline Linux yet), so this won't build.
Please get the DT upstream first, it will then come in via the dts/upstream subtree.

> +CONFIG_TEXT_BASE=0x80080000
> diff --git a/doc/board/qualcomm/board.rst b/doc/board/qualcomm/board.rst
> index 18119cec5b1..f78c817b3ac 100644
> --- a/doc/board/qualcomm/board.rst
> +++ b/doc/board/qualcomm/board.rst
> @@ -57,6 +57,36 @@ The DTB is called:
>  
>  More information can be found on the `Google Pixel 3 page`_.
>  
> +Motorola Moto G10 (capri)

As Val mentioned, these instructions aren't specific to this phone. Rather add them
as generic instructions for header v3 based phones in phones.rst.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
