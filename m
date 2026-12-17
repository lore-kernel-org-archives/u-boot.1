Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B5C606A33E
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 20:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nGd683xX;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=kJ4SakFK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2DD39606ED;
	Thu, 17 Dec 2026 20:08:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q6Jc5ryxsKlP; Thu, 17 Dec 2026 20:08:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3764860FA7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797538082;
	b=HT6c7KpKqzSO9LVKiqIjJKqohTt0jkk6CEoVD4xlXrvAJnx0FJ+7fOUPamqwsuY04H2N
	 6IZPgEP6Zwe/T5uzMxR92iWi7t1LHXFr4PL4RyaxLvdBrgEIA/Pop3plbzcuQ/Wjsn+6V
	 f+AbpIEOxAWIAmBXiR7vkgctSO14d9cKR90EtvcgexyZ8z4qFuEqAyWWbvECDkoaIuKhU
	 Omq6PqlL5qA3iJs5FPQGIv72Ga6hNiUoHBYI3Vg+2Uf9skD8B+q+8M70jTdTNmoNkptRz
	 PZR72N5kg7V7preBYbZzC+SV11KBHIdmJm6VH9BHSfxJrHijurMKoOPKTMdrrrRxkAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797538082;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=DCDGjqTBnwlKskpMV2dPUaFLU/ylt058nFtKYdShRIY=;
	b=M2rDERjhAea5IXpc9yopxigCgeSyDkDNAYCPeFfD6/EMjXeiu0OUC1oH7D7iF2UBoOgQ
	 A7nUvvE7Miro5nv0PdmepleFNeJlhx82uWksZV4leqWzj3Vguc9ys1iLYmvbtXk45KxWf
	 s7VCdLyGpAIZxVUefrD9lyBlVQYeE5ht5fFJo08pzkUnpISwCzVCt3yjLCf8+Ykv0Q5/K
	 aE8vLTeZ3maNj0StHIOofjRSt5jijg9YkTUFt36Yc2ioPLVcmj30ieOhnTikXv/tp7LKm
	 +28TvITi+ygCebUOr+TchwmM7M0gb3Hv5XP2z9qrCZPcq2zVGBwYXFJj490g2/FvrqQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=kJ4SakFK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797538082;
	bh=DCDGjqTBnwlKskpMV2dPUaFLU/ylt058nFtKYdShRIY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nGd683xXsIKtn6Jqt1IVHsxV+J5jYwHT37fjDrDMVURwun2/e1MY7jAIF4VEbf83I
	 69il1MhuGCBh55RopEX+J3biYLnM4gFoM27uNe7CdV/Q1++7lWDlSuD4ikDc/Lc6zP
	 ieES8Xt5UW0gLvoDOsbenVP5TNiJqN1C1+xarRhKp8X8QXjOS8WeSb5HrnY/uvjXNg
	 EY0LRKQImj8ETBODan6Dv94uHuK6b5M4JC39QjSHCxCmkjwHbRu59DuQZGTEtbtLci
	 z/J9UBlvI9t2r5/8VR7RZOP/0RoK2ki7mpZBrxcECAdTr4uXxSTaSR4rRorwRpbGyv
	 TtMfudRS2vM3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3764860FA7;
	Thu, 17 Dec 2026 20:08:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C147C6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 07E9A60F9D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QJsQZ_yxECnA for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 20:07:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F198E60884
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=kJ4SakFK
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F198E60884
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:53 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-7206decfbc3so702295eaf.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797538072; x=1798142872;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DCDGjqTBnwlKskpMV2dPUaFLU/ylt058nFtKYdShRIY=;
 b=kJ4SakFKMrRp905Ww8GRhAH5GhNpqu4xEn+JrTsMPEp+yiCuI2Gd5MDwpRhANC/MKc
 WWfLSoaGO5f/O+6TZAkkObRZV/PUK2P4sOsFsUT04+FmI6m6g8YznqN7f3jUUFalz4dw
 ktV5kyDbvOlW6rmHlwYRRz5K21QPJP1cEJeyU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797538072; x=1798142872;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DCDGjqTBnwlKskpMV2dPUaFLU/ylt058nFtKYdShRIY=;
 b=LOJ7iPIyPbW499kKQ7noVuDV6TPPZUXOwOgtic7KOWYW2XRS8XzOEf3tlAT5g3uqWD
 uWcSSkx59q1CRy9hUBlGK/7q9Rn4/AdQjxQIQH2PZb6ATV7REtpzC9TfrdFrPXY0aK3K
 3nVRKGQD/VyLicoO9sD2QYhaoptl1lScLF5DwJ6VYkik8lu6asRaMZyrJuLwqQzd2cLq
 8+HvJTKzaPM8sBzoZ63w6EceQVoH4WeFXJsFKcDWcOlPspGWk1wilsGHK0ghCOu9nH/Z
 HYWvSWonFb76gQouoc8UUE2gF595JUQPBQP+je3h0j/6R7Dv9n5iiL6mktbDBfSgXUDK
 clvQ==
X-Gm-Message-State: AB4q+uF0CGGtpg4CC4k52FgW+spLvfykFPhLjSBiKjFz3o7D7O2s9unT
 fchAOFKbKtrL06th+3H6iMd5+GaCqR/DgSbv5wWOFqkTd0NbChMBRIBCUrzy1FqytnU=
X-Gm-Gg: AZFdTZcFPOpdjYhkSW/dIpqBT2TZJ2/DENFknxzDD+tEPWtXDd9IXlLKn0P4RyCrhJ5
 o/kaEN9RhMnFip24TlnSV5ZwHi4jH3607JX6XdVhAHOWV/HS8Xw/sXGvXUqVKI98OW5OfA0WZS/
 XcrEHYRVyAeiiMq4gZHaIGZLIhXtBYWpNHQtfZtjvSs6ADosvyXQnzh1T1schrk0SNKlpSug8iO
 KHvJEYBBOlFHa/T27EFYtSSNhg/OzH4mlEGJocIPG9PoxpgKqXlb5LuX6XU00y7kQeuES3dtNVN
 u5SsziyFIuMmxUpc3dQkAjlKioMe/nyKeRYO0LFwqTR3Rw8UE30La3bncyBfu22FSAWqSnVqs4v
 Wh6EmEhFj2NDxAOSM5YLVtZOC9/Va/dliGXTjRlz20i/M0+fqv/wffnx0/5Loi8z9DJc6Hc5QYy
 NkpSzj3lUdrsgEha/e/AALpZceCQ3eeEiQnxQQeDoI/7VDCVu9gh/xlAuwaUHtlbveD3658Z2H+
 G+KTpkIh9+fraXNeydy8IGFY9CX0ZcK07ErVST5bRnpISvc1oV8KxiqYGGkp4bSBtIrP3v/O7Td
 8boEvoWTxtw1e5HXkGjvDcAfQlXbmWnFuO7X/5BAW15v7MumFJ3us2Vg1LUYZ3PIjLVFwdbQGLZ
 IjPJFnPCo2Dzu4Lwntlt8PHJqPEDO8J7nmnQo3mVsf0QcS5lSFiFrU2j+U96DsfKekyKaIG/723
 wsu1RP0zM7aaSIXsFDdlZJxZGkLwp3+l5vigE1xbRK/YsKzjzjMsI=
X-Received: by 2002:a05:6820:1385:b0:724:59ff:1d51 with SMTP id
 006d021491bc7-725d918385bmr2403313eaf.57.1797538072654; 
 Thu, 17 Dec 2026 12:07:52 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-50af7968018sm4142151fac.17.2026.12.17.12.07.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:07:52 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Moteen Shah <m-shah@ti.com>
Cc: u-kumar1@ti.com, gehariprasath@ti.com, n-francis@ti.com
In-Reply-To: <20261124081525.1719157-1-m-shah@ti.com>
References: <20261124081525.1719157-1-m-shah@ti.com>
Subject: Re: [PATCH] arm: dts: k3-j784s4-r5: Fix FSS range for OSPI1
Message-Id: <179753807173.1207756.4618145030773052451.b4-ty@konsulko.com>
Date: Thu, 17 Dec 2026 14:07:51 -0600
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

On Tue, 24 Nov 2026 13:45:25 +0530, Moteen Shah wrote:

> The R5 FSS ranges override covers only 128 MiB of the FSS data region,
> ending at 0x57ffffff. The OSPI1 data window starts at 0x58000000, so
> translating its address fails and the Cadence QSPI probe returns
> -EINVAL. SPL then cannot boot from QSPI and reports "Invalid bus 1".
> 
> Widen the range to 256 MiB so that it covers both OSPI0 and OSPI1.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] arm: dts: k3-j784s4-r5: Fix FSS range for OSPI1
      commit: 315327b56702c56f684e43e9073bb4521fa58ca0
-- 
Tom


