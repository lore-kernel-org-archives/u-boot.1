Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7B1606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=g/0I3SjF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mE3j+zIM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D00A960B36;
	Thu, 17 Dec 2026 07:57:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ii0i3TPkt2SI; Thu, 17 Dec 2026 07:57:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3159960B3C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797494227;
	b=COiKmJRZ2xwWnZesRuBs/jg/lJ533k/Wz/gD48LmyGA9/ls+ALKsCMz+YNI4K8jSTW2N
	 IvggVOsJPbnNxC2PEyD2lQS1JvV6ZnPpZlyPLp7/hOrBUws5fsT/gZc44yIqAusAUGLlX
	 Rf6KKbEnsRGiJhsVQosfL64Xl8VUS24Wn/YB4ATHOJmypm+4WYpRpsaSnW/6+XkIlYT+Y
	 YV6PB4bKL2v6q1gbwMylRtYFKQOeSG/0e8siuBXbq1vY+qc31iEUvsuqR2cPwX1LQV8aC
	 PHHrnhZckX4lQBkqKKoBpvRIrTru3dC60gzqLHZhrFPzB8m0+etNwMmpX3C2KROl6ZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797494227;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=urLYbdObRoXKCImTYYs9tOThgim0tcMnV5YMn9yEZPA=;
	b=VsE4Gp7rpvC5GYcHX9DuBmt3ajDNDeSTmXYQq5XtOGlovS0J0Xmw/iT2t44cWij+uZlf
	 lCc6A3ILNm7OB8dM0jcA19agz96FcP6OlY0Pg9QZOKTXXmtH/fVeF8wRR8FSstzQrr2bv
	 451Thzz2ew25NAOX2kxj+m4hRdOd04d5LpdZsqfQbkjpH7iJlcywUYrLeSxrTjTjI0nhX
	 Eeehe43HBIH2VDtXrMJbhXVhQ0DIrKYRLmLDATwh7XDYoWkS3YPhDvHlJPCnTnQXMu8/4
	 yWDjpJsiAT/j9VNUZyzMN1lcwZxbaj07WueSD316cjGa+nuKqnN9NWA7oFKbgFerrVg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mE3j+zIM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797494227;
	bh=urLYbdObRoXKCImTYYs9tOThgim0tcMnV5YMn9yEZPA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g/0I3SjFCknmuuohksbUVerBImMADU8R5jF4hfBwJy8AECwWLCMqhru9wvVz51Q45
	 OpoLrgt59/N1H8eBjHjta3aEk5BYh9j9mI1D+/6u4uIcoNc084e7JxvGn7/5Oyhry/
	 MyLGulnlcsRm04+tBvOuzKgoxsZeuLPWcSv72WoUTDgE7U9DYbe8VsnamxYD9jIomn
	 Tf6BK0YTybLBuJ2YW/LHhSgaWV2/rmH6CgODJPi5lUCX5TQmR8wiZ0cGkCSqFAFtKr
	 qeMaQUus0kChLNlJ5EDtQiUQjVRFXiSHsUPRmQfZF0oEHxepfX3mBTMByJRiw64t3L
	 91d8ygsZ0CLkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3159960B3C;
	Thu, 17 Dec 2026 07:57:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 89A2C75E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:57:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8702A60B3C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:57:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MP0OJx_rs3FB for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:57:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E573260B36
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=mE3j+zIM
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E573260B36
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:57:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1666140320;
 Thu, 17 Dec 2026 07:57:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73E21F00936;
 Thu, 17 Dec 2026 07:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494224;
 bh=urLYbdObRoXKCImTYYs9tOThgim0tcMnV5YMn9yEZPA=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=mE3j+zIMJxXtO/MJLReC8J2v0adbkkbuCj5/cFZh6nWZGXDBIbbQafHFmBKXQVi3u
 x1X13zwqFOUxLMsn4mgrRFoulgw9tXWONL5I37vPnhwmypu9y2RJR5gZBKdUds7FBS
 9mffvtfZFmj21P+9I1V7ZyO+H2JZUH46xvegDAcWl5eCf663RZ1Z7sWnLF6jmiOnFu
 qZbVBrk4J5tsvVT98YCGVzMmtqeQoDy2uEdWBu7hAVIlMfq0JAuYIkRMHyj3Urb/kG
 gg4nVAxqrlIUUerUyBeZ7PaoEnooZRMOEkXlUl7dI/DKbTVFm9U0ciZUfn5t8solLF
 KQFbeJT0mZ1LQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] configs: add generic efi_secureboot.config fragment
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: trini@konsulko.com, casey.connolly@linaro.org, 
 neil.armstrong@linaro.org, sumit.garg@kernel.org, 
 hongyang.zhao@thundersoft.com, sjg@chromium.org, visitorckw@gmail.com, 
 u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io
In-Reply-To: <20261116062941.2829602-2-aswin.murugan@oss.qualcomm.com>
References: <20261116062941.2829602-1-aswin.murugan@oss.qualcomm.com>
 <20261116062941.2829602-2-aswin.murugan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:26:52 +0530
Message-Id: <179749421208.26825.14016215591412230431.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=957;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=CY+1urDq+x7HTr1kzD4nzbT4uuSikEPaXA8UqpYA4Us=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVp56eUnwsK+ppm3Hglu8vpm4K/8PCaLur1kK+13B55
 ITY/1IfO0pZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAiX3cz/M/ZcPLnofjolCXi
 rDO53SdZb/j+el/sDhdT/QgBm7LCSykM/4umFdX+6ZXgdPi2IsGCN7RLY9mvpM0yr/baPj92WDs
 ymxsA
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

> Add a generic configs/efi_secureboot.config fragment containing the
> Kconfig options required to enable UEFI Secure Boot support
> 
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
>
> diff --git a/configs/efi_secureboot.config b/configs/efi_secureboot.config
> new file mode 100644
> index 00000000000..088dbb9d02e
> --- /dev/null
> +++ b/configs/efi_secureboot.config
> @@ -0,0 +1,8 @@
> +# Enables EFI Secure Boot support.
> +# This fragment is generic and can be applied on top of any board defconfig
> +# that supports the EFI subsystem
> +CONFIG_EFI_VARIABLES_PRESEED=y
> +CONFIG_EFI_SECURE_BOOT=y
> +CONFIG_FIT_SIGNATURE=y
> +CONFIG_SHA512=y
> +CONFIG_SHA384=y

Why are SHA384 and SHA512 needed here? The guide in the next patch uses RSA-2048 with
SHA-256 which is already selected by EFI_SECURE_BOOT. Also, the file is missing a newline
at the end.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
