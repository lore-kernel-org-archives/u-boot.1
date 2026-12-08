Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E108606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 01:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LlFsk+MK;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=I25dR6WN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2797860A88;
	Tue,  8 Dec 2026 01:38:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4qY_nxI1DC0E; Tue,  8 Dec 2026 01:38:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2A7B06071B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796693911;
	b=KlhOs/Df3zWDFEA3pVbcbu2tBKVhwk8FFRHbjzwbRpvIbf3es6EotXP/RT/Pmt5+boF2
	 /5Geq2JaqYC7xYDTWW6JDSCTUyp8e3F28z96/MpRBYepjyJO+Hji1ZABZH5lIk+AmuB0z
	 iqLJbZHepyGppID2teDRt9jsP3mRlLdX75voLR+2Q9Ir33BcU2Vc2p/VEJuPl/7pMs4iK
	 wgLwUMhXPyPZ3aLPexeupcWh4Jjqj64YtIA6OXqNUj62IyIxTDZWbz3V67iomlkmfORAT
	 FxuyithDTebabVQpnWcrS4SBFJhipln9FDzhJG+QcXLt8BhobNsZ9vvql9kWfwidbjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693911;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CG+Hrl40hZlnAKp+ehA2gOzJofr2QSRbvaZ+JuRb/Es=;
	b=svjD+pPUp0zr3UtNN4hZ1b/YMYlUmpLTs0DQOO+h/RtOIAYBV11TkrUTz9S1rP/E/rfn
	 BtJYWicY2uJvZAQfNrOMb5LCLnGrqAfszb9YUxhX01A0HjneBL/NVesc8EnP1VUI0PPz6
	 hAMkLyL4tFhJ2Qj9O4a1iNdOaDX6QJmzgAwZ0yTsU/qXpWxJxFXyGZTjuQE+r02QdfdDq
	 o9p5ibiJKKci5X7w+2mFgN1XKn/aZKjvvqhhzmGRcQZR9Zzg1LmpDWeM0goAx3iljENzD
	 BSntmuGHQVo+Nw39ugHG1Mxtrc3xWzzrXxk6svYDxG/YYC9sTEjQ4Pgv9YkMuZNHW+A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796693911;
	bh=CG+Hrl40hZlnAKp+ehA2gOzJofr2QSRbvaZ+JuRb/Es=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LlFsk+MKjTZafvzZkHXm0MJ6B8AurKBz0D9braTiG4wU/JWBXhnbwTYM82NGDJT9S
	 XfKtlu6T0giFNhO2/qbOiOSfhDh/INefK9RY0Ir5+tAYUg2Tn6CgrZ64Hm3uXqp/J1
	 ULVVtQ7BK9mTYoU5NqzPnKyLK7KvjDA+Z1IPv0L8mpnzriC7LXffNZxtwEcqFJRxKF
	 tltqJtLXAEb3UE29cd2kMoXDNlN7hI1Z0O/bd3+RaLyAI5QswvtCOEUunUwGqrDKGx
	 gOPNIO/yi5SgQWKfxjtPkFj50FGTbs1FzX1YViKNi64whXO5qiVJVri6HEzPNW0fWe
	 817aJ6V4g9JOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2A7B06071B;
	Tue,  8 Dec 2026 01:38:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 60675325
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 01:38:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4585E80C77
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 01:38:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kFf5VCnoGwdK for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 01:38:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 39F2A80C76
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=136.143.169.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=136.143.169.15;
 helo=sender-op-o15.zoho.eu; envelope-from=iav@iav.lv; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256
 header.s=zoho header.b=I25dR6WN
Received: from sender-op-o15.zoho.eu (sender-op-o15.zoho.eu [136.143.169.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 39F2A80C76
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 01:38:26 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=I25dR6WNUT6E4atctqqcr6sK8usqBdPBBQnmfYHBpnImeWVr4JMwT8uYXGq+T/ACoSy2rAzjbOPUx6DAgZWc1/g7vtDUKzq2eCO/0d9CXkHqHDmvhvT/6VKiRzEeCdKMeDFY6LN7eK48C6tpNLyGlBr/TSTVJysa2oyxkLr2/us=;
 c=relaxed/relaxed; s=zoho; d=iav.lv; v=1;
 bh=CG+Hrl40hZlnAKp+ehA2gOzJofr2QSRbvaZ+JuRb/Es=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796693883153968.1472928698107;
 Tue, 8 Dec 2026 02:38:03 +0100 (CET)
Date: Tue, 08 Dec 2026 01:38:01 +0000
From: Igor Velkov <iav@iav.lv>
To: Sean Anderson <sanderson@brivo.com>,
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: Tom Rini <trini@konsulko.com>, u-boot-amlogic@groups.io,
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Nick Xie <nick@khadas.com>, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v2] mmc: meson: Parse devicetree properties
Message-ID: <20261208-re-sean-meson-fmax-2@iav.lv>
In-Reply-To: <63a09277-65da-4987-a2f3-9fab2e899215@brivo.com>
References: <20260824132518.522252-1-sanderson@brivo.com>
 <20261124-re-sean-meson-fmax-1@iav.lv>
 <63a09277-65da-4987-a2f3-9fab2e899215@brivo.com>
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 9:31 AM, Sean Anderson wrote:
> As it happens, the reason I wanted this functionality was to reduce the
> speed further to 25 MHz. Maybe we need to add the tuning from Linux...

The ODROID-N2 eMMC failed at 50 MHz on the input sampling point. A
fixed resampling delay from the DT fixed it, without tuning: "mmc:
meson_gx_mmc: resample and DDR52 for the ODROID-N2 eMMC"
<20261130-n2-emmc-adj-ddr52-v1-0-95dbefeda608@iav.lv>.
Could amlogic,adj-delay help your board too?

--
Igor Velkov <iav@iav.lv>
