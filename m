Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6B6606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 03:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eYLfa9P7;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=XR6w2drE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1F7398100C;
	Fri, 11 Dec 2026 03:53:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hNjqELa1Kgyv; Fri, 11 Dec 2026 03:53:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 71F9F81036
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796961196;
	b=Qu5/REbhHKSBkWoPC54eIUV+RfJ9DE8z9VUmZVdzsMFRUv3eSyAH8gzMfLhzlz/Lk215
	 iuz6CfwmPTk6rxgKzBIufSrw9uWgDWrJT93LDXSz0vNE+LvnlzTp++ovZb5VOOuwpeRrS
	 V8ZuDnUWpiaeOSupqclER9BJcofAdpnSdvr1Qd8e7KxCZiOz7lsXHC6XcsajODhwwdI/4
	 Pei9Q9/M+GTBvZ3WBhEboVq2xGF9+znbVyWWt3UaS7qBAELz3XCuirVQZoDCszv9PaAiW
	 CmtoXx2R/bQb4QTKPLpdmvFrm/Pa/oVdKL1sNtlclzsUrNO9wy59B7kbRiFJ1jucGSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796961196;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9jSkllIwRjJbifNGmf7cEMzkg/2I8ovy+6IdtuMt3WQ=;
	b=ULldCgXoBMVAJrh5Jb0PuTW8PXYfB6nYpZYTZxN+QvT+t8So2HnGoklHJzO5p9jMmMrP
	 ZD0QiJq82kFrT2FYffVDYe5218l3Fo5yGCz9+/MgoF7IcOI2sHgFlBWlQX9HiVuPxq0bv
	 pREhTF4hA3PRt6IOSvpUgUpE3JjuBRHGmRk18nDwbOTEVUUEevQ1TepdWGX8wzAajCjqw
	 WMwWOU4vWa0+KNIOffCaS/sk6Sq/7tMg1p2y6NwCQLEzK+fmE6MdLpCZwrYGsvIQYP0NF
	 S/B40zmwqJC4LDWJcLbKQejCDQCi5nmvmOwrVrMMqzpGPAyAuxamTQQtfyQ0izMZJAw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796961196;
	bh=9jSkllIwRjJbifNGmf7cEMzkg/2I8ovy+6IdtuMt3WQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eYLfa9P7h0lhwj6CCOpZsaeOadFKp2cTZI9gFrlcfZqZjcLNa2sKumSbeFgwC4/az
	 6DLGXR1GUOIloIr05RIhwk7pNROlIbBAVyye/AjoK+hsePakADN2i3AJuLYc3M8vlM
	 l02MQ+5AXeTvcxRFhYj5uEnlzijw37RYiCpawGlMOJymHZdQLb9QxMgLURe86D8nE0
	 bvmGCqHFTibh87QyrZqFSdkM1A+gABuQLMsSXrDSVJYi3+2w+uIy2Lew4E4hb1295W
	 6AcDm6CZJQzIzC/gxkNmJ5q7wGcu5LihZgIz1e7+iD7wEzdVTpMrFAIi0c8uUHrRam
	 xyZEvAAzuUVYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 71F9F81036;
	Fri, 11 Dec 2026 03:53:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9FB8E372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 911E460651
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mTPzGKnvIcAO for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 03:53:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5938E60612
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1229; helo=mail-dl1-x1229.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=XR6w2drE
Received: from mail-dl1-x1229.google.com (mail-dl1-x1229.google.com
 [IPv6:2607:f8b0:4864:20::1229])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5938E60612
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:13 +0000 (UTC)
Received: by mail-dl1-x1229.google.com with SMTP id
 a92af1059eb24-1b5d5df1f13so485701c88.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 19:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796961193; x=1797565993;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9jSkllIwRjJbifNGmf7cEMzkg/2I8ovy+6IdtuMt3WQ=;
 b=XR6w2drEWJCS6sPxttbWXwPPPWqjMidPJv7NpEZz6uOgn2a9ikPnfmWqXF71oddb2C
 hts25OLxbp2utyKKML45KjVeEu6ZF6/be87Mh8LLSF9iOjpInVyoQb32WWWve5bd5Co7
 KUv/Xar2TskxIfwtrvSqz8/R+vOzh204hLBF/GslRNlUBL7jBOzUXZ0IXLcAeqr5RA79
 pqdbuLcFePltXZXbB6U76AUZ5dkIU1SlyuxLX+WH21LCTm/pdNuQb2TlFyz9Af08BEoR
 NJp5beJ6rTQoLmyuCfwDKxdFTez2QhTcLZ8eT5DmGq8Ny4jghSbyL8JpAUcdttN0Ayae
 hc5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796961193; x=1797565993;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9jSkllIwRjJbifNGmf7cEMzkg/2I8ovy+6IdtuMt3WQ=;
 b=K9FVibStT2xE8CVfk4/ljXJJlHw2G45BvrIS56IK7LUUSnuo6dX4Mnq7PKJWDQG9ux
 tqvwmF+0qnK0jF0WmnXZe9j55sg+dyRoJwqNO6j3A2XUB0QrNHR+sdVdeuG6Km63rRgq
 sxsvoJkOiYOAG4hsyEX8NxJbSuRuUo2+2cdf1jx2aeswIuK5E0sOPaC+MF8SssK8moOD
 snSffXZd3K9yAVgHioIBoQWBTpAKMzNTnfnwZIEf/K3k8TS7TJz5ZYoLvckfymmQrLxA
 o7zjsocS57LMsLg28dZ6/4l1KdPc5SIY+OYmkuRC+3uMpCH2auKzBoPieCKzgZhLhz+J
 qsuA==
X-Forwarded-Encrypted: i=1;
 AL+hErHsHeYBmBWP/MTvOZty+hlqtP5/+aAFno1vUl94UTpL/8s9sZ80Rv8SRpBqAwJySubRCMUuErM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+qz6E38mldvDTanQdrfLU28yyCYhcaRW+stCJRSwipIYQSAcrH
 torREicIKIoYqDg9UT937jUya0Vp2YFxudGMTmXiKPjEz9RAk/lBLnS2MpqtDJaLwrg=
X-Gm-Gg: AZFdTZc0lwpFEgaJJ6g8OogxV1n0UmTim/efFXjeRgwLMqAvcVBUaVdrN2TFfL3Pv0x
 X7sN73NKlunM7TsguqA5bpj32YwZSO9xJNZA+O2oUVcdG6P9B9PoLjhsiu7YB5ivRp10zw+SR9T
 OGHP3IpEvEVFe+Ui+KIf+XmQzlBZ1Fb+oTMBFCBXXAinoi0NhmhXzg6gziSIHc+/vfaMyHHdxBZ
 aMZoVIfUAO+emrpuh3I9hWlxLEjFUmEW+NhonWwePnllXWW+xMpaMckDiCXoGQfqxpE4ZY/c/d+
 wqd1Rvg0MTQUQWiJZF2IyaZQFs9G5OTNGEUwKl0/MjhUBM5ci1HELlHytR1ezItm5YP+MNAKYMj
 Jyex605TgXTwQFx5j5ufZSgfQMh/Vt3qw19g3eiq50Svhv+l0IUH+UtbAyClZM5WWeBha0pEGwg
 LTZIkIqFZo85wCNFp25fo1iJZoLEBFzsnzytBCs4oY6ymUyCg27Q2w+gV6IljftcfeL9KbkMeXH
 G0Th271vK9NE4ZzRLjmNOHyUmtrTJ0p7c/RlsyG2sNpB85QbsiwstYWyFy2D8YI1aaxoI6kYyTQ
 40eOiTxT0ok9+pYSfw6oS/YqP5RMBQpMtTOYYRVCtjTO
X-Received: by 2002:a05:7022:b883:b0:1b5:281e:1702 with SMTP id
 a92af1059eb24-1b614e04f51mr1141931c88.41.1796961192573; 
 Thu, 10 Dec 2026 19:53:12 -0800 (PST)
Received: from sw08.internal.sifive.com ([4.53.31.132])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618c54848sm1135605c88.15.2026.12.10.19.53.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 19:53:12 -0800 (PST)
From: Leo Yu-Chi Liang <leo.liang@sifive.com>
To: Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: Leo Yu-Chi Liang <leo.liang@sifive.com>, Tim Ouyang <tim609@andestech.com>,
 Tom Rini <trini@konsulko.com>, Minda Chen <minda.chen@starfivetech.com>,
 Hal Feng <hal.feng@starfivetech.com>,
 Tianrui Wei <tianrui-wei@outlook.com>, Sean Anderson <seanga2@gmail.com>,
 Yixun Lan <dlan@kernel.org>, Raymond Mao <raymond.mao@riscstar.com>,
 Michal Simek <michal.simek@amd.com>, Guodong Xu <guodong@riscstar.com>,
 Hiago De Franco <hfranco@baylibre.com>
Subject: Re: [PATCH 0/2] riscv: Add support for M-mode IPIs using IMSIC
Date: Thu, 10 Dec 2026 19:52:51 -0800
Message-ID: <179696098140.1299324.18302916881254318632.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261107-mimsic_ipi-v1-0-c08bdd2bf482@oss.tenstorrent.com>
References: <20261107-mimsic_ipi-v1-0-c08bdd2bf482@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 07 Nov 2026 18:42:00 -0600, Anirudh Srinivasan wrote:
> U-boot currently supports M-mode IPIs using the ACLINT MSWI device. This
> series extends U-boot to support IPIs using the M-mode IMSIC present on
> chips implementing AIA. The ACLINT spec was never ratified [1][2]
> as chips with AIA use the M-IMSIC for IPIs instead of the ACLINT MSWI.
> One such example is Tenstorrent Atlantis, which does not implement the
> ACLINT MSWI.
> 
> [...]

Applied to u-boot-riscv/riscv-features-for-next, thanks!

[1/2] riscv: move ACLINT MSWI based IPIs to separate Kconfig symbol
      commit: 77e10570077bd1c9c1bd811c0f30a20d3a32e65e
[2/2] riscv: Add driver for M-mode IPIs using M-mode IMSIC
      commit: c4ff776cb992c77ef5dd815c291ec3bf11ac7c76

Best regards,
-- 
Leo Yu-Chi Liang <leo.liang@sifive.com>
