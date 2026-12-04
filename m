Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5775C606A32C
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 00:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZL/22PAA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUrqA4DE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2DFF240586;
	Fri,  4 Dec 2026 00:59:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V7viVMx6ffRO; Fri,  4 Dec 2026 00:59:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 912024054B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796345949;
	b=jOatClsELoWAkzdkygmFpAJPrbII/U4IMSwSvH9gv2W3sDGQ55SWN083cjJR7v0SlKTD
	 aPmaEbFr8hc3SKME2OdsRCJ/SIxlgB0MShKbDesIUpDt0N9nOq7DpTg59b+N0Tp3dk9/a
	 Q8qrzpdiNYo5y5S1fLTvO1LltdzE+Gjj4QpRRqVl2iqcZTNfBuT0Iw/esPKo3LRG/4lyV
	 Sf7quv0I5RAonb+BiXcc/L6ZntAB1HxBL2XlAEtENP5vBulXeaHUh619GcOl+M67omsLB
	 5lVwmX3wAe6fNfdcdZLl5wz2i32WVoL8q04fP38rEDD/oZpjXViXIFckvAPLJ5mB4Vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796345949;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TTKeQsz0M1cwgbC3XuIMX+v3FyDrOnmyX0CJ2bWS3V8=;
	b=ogNHMALFOAKvIvZTycdONBVmfex8kDIIWoo1QR2lIgG9JRsoaFBjW89TwvD69Cp+50mu
	 QTt31X6K/AH12cCz6upau4KPosyqQSR46Qj+MqaeK0JnZf79/kxo1dnOHe6ks14/nSQfk
	 6rxBAc+Lpw0mJUGXou0KpTWuHrW0g03hwUmoFGc40fjiI+ZsjwNW5vGhVC9zT5VK1bQkJ
	 rDuddGxoJaF0KeMJuDfwLS9HvWGkFby7eoW78Kg9eFK51o7FqOMkjxyna6E+zBvjYKM8u
	 opg6djuZDBUJr8KcMxeyR0+RAi/h30HjDuFXGdGWI/LyS8zVNJkjxpQkrxojpbCtYQg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796345949;
	bh=TTKeQsz0M1cwgbC3XuIMX+v3FyDrOnmyX0CJ2bWS3V8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZL/22PAAdMovQFtoU1Ofy5OevU1vmysKLUinrpBavG2ZLSJsfy5kr55Xc4mL2GEaT
	 YkPnawBqXxQCLLhaf5UAEp1tOBZ5aEaO+zq8YmE+beAV22cf6MCfmNGOis43FsERsJ
	 Hw9z+eUKSrvPDLiR8tFl9PLP5Gln7Bckd8sZRCVB6bMHHdMTdE32FzT/kleHRPojzV
	 SKp0r5S019N1Z769CBgJ8+5OSwtQYgayTC1MIb69aasGb4jbHe0SDYbptR2DPuhm5H
	 HZMtDFmr8bO2cRKcxwqjUpRPGbV3R4iRi/tS+4UeqmwCkDFlJZuqOMteTHtu8IbJOU
	 teOrPkcPNQKSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 912024054B;
	Fri,  4 Dec 2026 00:59:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A21CAE0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 00:14:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 93C8861BAD
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 00:14:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WYXdVfgbY6_D for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 00:14:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E612E605AF
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::132a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132a; helo=mail-dy1-x132a.google.com;
 envelope-from=ragaprasanth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fUrqA4DE
Received: from mail-dy1-x132a.google.com (mail-dy1-x132a.google.com
 [IPv6:2607:f8b0:4864:20::132a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E612E605AF
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 00:14:39 +0000 (UTC)
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-386c71feeeaso423590eec.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 16:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796343278; x=1796948078;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TTKeQsz0M1cwgbC3XuIMX+v3FyDrOnmyX0CJ2bWS3V8=;
 b=fUrqA4DEADyarffBcdYbLZ6dxJ/ejmw/GuAu+JAbBgZkyJQE+XlFUOPgKDHCG/FTPb
 1xlNXHAxufL27rar2hmssdtpMOaX94Ghre6fAPGzYSVM+sI5kyRdVNq3jKZG1R6HxsbL
 E5v+q0rUtayvt7zNVhGKu0CSNztzfnmVqk7LL5ZXfKcvRqwHK7HcD9lc8TvcgTkNRD2r
 KajUy+/pZ8Al1E/N6xMbEXJSucNwhGZLXcujuwo1xq3jqML4vDf2ATZYdtKibSuLR5/0
 s/P4ls8VzuopO/F69mfu9JPwtGQF5hZKsX2P3moy18urL/UmHXDgQl/k8D9OKWS0I8/T
 sYmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796343278; x=1796948078;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TTKeQsz0M1cwgbC3XuIMX+v3FyDrOnmyX0CJ2bWS3V8=;
 b=WY07BTzfoAC0msVkgrAF5vneLKvzItMggkxMOe8Bh6kqPmZ82Hc8r+pwxO5++kSZww
 fOT86NXhJV0sdDtkgxnHfoBSPiR4Z2TKRQh9PSYGi+xVeXAqqZa0orG7benwQ1pN/9IF
 0IFyaCKs0ibPHCZnMEVQWcxXfhYwifMUE9YlwlM0X/UlAKD4rpTQhZVg7Wuh/8Kn/Yrx
 axJWFR7AKCuvieW2E1xjreKs61LsPuRfadkuL4Qsa4q6zEoZiPqMuTtLd9csSPn2YfDI
 xaf/759GWNBUYixE21Mk7tGXmtDs0cX9FGkx8r+5sFdB+h5UjPWWv6rVC+jLCyZxhEzf
 APeQ==
X-Gm-Message-State: APuU4Z/ULoxqIkajyqvkSU6RGXoKT6NytM2CbEsuzFK3Jx41hTDRsc1R
 Mch5u3TNsVBUuifjdr80tGCoR/6tv9oF4sCHqOgY7Y+YQwqeFkKIZ93qVtZpfb+YO14rFD1L8tJ
 u8rBvO2dlOYsuViPL/6iVo8vYB9/NWGINH8Lt
X-Gm-Gg: AZFdTZeYUpUiyzwTComJ4nWBPhJlPbF0tj2LftzYXbqZcWoq9351mK+B+Cf+9TLu8eU
 5EPnJlkkw15yRKH5I42PLTXlwIAeQ5tFleKN2woF7p+fVfoFFDpVh9YLMcKEDOgulILQXi0i7Dx
 K3XwjIvpNaHsv1DHodwS9XEYDyqcK7T/2MXzzP1TrOotb3tEUXrogTxUInfHzluIUvcd/WFbCk7
 UwoMIPRoxsYnEMevnY9PeBPNZwwItO9BENtYv54/UOr2q9AIaFaenwxDEy3xZ33N3TSlX3il4Tj
 KuCVblSalT3IF1zjRG3Hqam3I2kYPduxvG/Iz3DeZYJy8VysdHY0sN+Xd3Wlr6NQ3/YJ7Sfbuxt
 vYXuapO2GtOs2ZFzMxgGWAY+BBaQpIKtYRqEGkYU=
X-Received: by 2002:a05:7301:fc8a:b0:375:7be3:1bbd with SMTP id
 5a478bee46e88-387521b3c56mr389075eec.23.1796343278157; Thu, 03 Dec 2026
 16:14:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202070046.3548590-1-ragaprasanth@gmail.com>
 <757359d1-d9c6-4f41-a124-45802b17e648@arm.com>
In-Reply-To: <757359d1-d9c6-4f41-a124-45802b17e648@arm.com>
From: Prasanth R <ragaprasanth@gmail.com>
Date: Fri, 4 Dec 2026 09:14:02 +0900
X-Gm-Features: Aa3M54oaR1ddyeK_GiGECSIjsRLxZqO9GFfEHMVvxKE_YMIjcR8FP1BESheQkwM
Message-ID: <CAG7eodEfAWAbZj0rW4-DTxV+W96JUFqJf+8vJF+VpMnUYCA5KQ@mail.gmail.com>
Subject: Re: [PATCH] net: dns: check the A record length before copying the
 address
To: jerome.forissier@arm.com
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com, nd@arm.com
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Fri, 04 Dec 2026 00:59:05 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jerome,

> Which address would you like to use? The one in the Sob I suppose?

The Gmail one, please, for both author and Sob:
Signed-off-by: Prasanth R <ragaprasanth@gmail.com>

If a v2 is easier for you, I'll send one.

Thanks,
Prasanth
