Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116D6606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 23:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wWB0d5KA;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eRrGF5j3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DE2CC60B3E;
	Tue,  8 Dec 2026 23:13:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CGhlvo1uFV1N; Tue,  8 Dec 2026 23:13:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1A7D660B17
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796771607;
	b=li8vX9SIu0FKPY6S/W9SXkVOE2lQFk3+267juJJqSoOelIY7xIOSJXZddQyRRjQn9Y9G
	 io5ocHjRboddKpDEVMgO/VUZpyVnafJEuwk70eGmFXSOItQtQsfcI0MVnNQuJwBff8PDo
	 MbICjkssyh6ldLBSFFiBSIQL/RmqeqAr5q6W7TuvRvcQwBuAjZVgNr2uo4YYB0YWd12ui
	 TkKemFce3YqQxCLFpswo+HIZ86Gc/h0zOdvOnjDTXtluR9OCjJhRC/I8QiM6TIpMYgfue
	 GtlboMze4TFMHPir7o3AmwxtAFsTaFINoQkdW3SExvp+kKMogmW/qqrxyhgbNPYj7GQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796771607;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/bIspym1seu064JPS7SeNtIdRHjE8bptB04HDnGGosw=;
	b=UZg4HzvWoeldHCBLyzkb8rRFGChm8PpAA67rtHIjFKOI3ih/mqkafOLBU9EEbl+ILhRW
	 zkTiaObRN5NobqFikYFACj0j796dQf+FfeMJH/Y04h46BAxkxoJvJD9jVY2Que94m1CnG
	 vHzhexjTI2DhXyeBMcZI6W1zNNbOat16JYCktwfsmTGxoRG6ttHaoIUIfyas2lsWTOrxX
	 2P3fwDVqzROJTt7tAvHt6zLJD3Ntpzwrty3n4p7IKpILJd+1wDOaIiytXxVYw+L5SDslc
	 iXhXK+8DmKB17cN3L849UOTcOWdDlr9TVObbl1O/DzWCJQTVQ6Tjvavnuv7u/Mg/mYg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796771607;
	bh=/bIspym1seu064JPS7SeNtIdRHjE8bptB04HDnGGosw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wWB0d5KAd+tzAQauEbcyb5Tzdg2oLQNylb1vUvXoMxH1XeliZSfRSiioyYAdW0Eug
	 A9jykZRQD1oPH7PMwOU+8Bl3jfLn97/K4rTQU40eCAjYHieoyqeTXwudQXDTPdba0S
	 94i6jNWnGLGTeTdaHhcvpLbsglIeoqqlT22R738AsIY7o/ZdYH65N5O4xzMMGqQ/J8
	 oFmxETrxiBqcpIFZR76289njoNltXu+GINeoU2U66ohfp1hNDVIQIVZdtmDoUwiVTg
	 t9P64PD2LAhNWXOLre4mnU+X3OVIaFniP8SMQ8ILR4sFPhvDWvNxMgXEwFViukhgS4
	 q0VtEBtH4lozA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1A7D660B17;
	Tue,  8 Dec 2026 23:13:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D4721BF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8343180DEA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z74F63DgqRRj for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 23:13:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D59D880DE5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=eRrGF5j3
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D59D880DE5
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:24 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-71bb0f27587so216368eaf.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 15:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796771603; x=1797376403;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/bIspym1seu064JPS7SeNtIdRHjE8bptB04HDnGGosw=;
 b=eRrGF5j3oPixg7xXFYUSoRWjAvAWU5kB57/MLm8BsRAxt5QGq69MxhMuiHF0TU/dRD
 z17xFIk00S1gkg5woo89wiAMQx4rQGqeSJsWZA9b3l0QKPhVX6JqQTWPwT7FcZbzenjn
 j/qqW8qg375gThjL82LCUAQa9fTQIDc3V0pv59tcztr/cDHs1d22jkfoM6FLelolM3Te
 6DMx/qu55tBRLq95TsRNHNlglMC7POp7+YArx1wzhaq98XJY8/+GC6kWO79UigDwse0O
 0tp1EyMRpWGmCLQj6O9SE4NlbX5fW5F/IKzotsn/2B7O6//3WOXxSTWC3direAyFp8Im
 wVBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771603; x=1797376403;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/bIspym1seu064JPS7SeNtIdRHjE8bptB04HDnGGosw=;
 b=t6sGjccLMChkkV+FmAAmoaxtiYvALvlByyk9CexMiK5MLjl93V7BXjBoU8DN1fh3mj
 rI8fIbYBdQcKboKPCl2UWR2W15mXt653JNJMJwPcIg79jX0IZOvRfBt/p/beg7VJq958
 xnKZCDHmv0RNP3eXLNPgVI2ZZaTylGkBc07WF/ZbybvdZrJG9JmwBHuVxRBd+pD2RVVa
 aWx6oZ9JLLxpXq00/lvV/B1tR3Y2UKGw7eHnIYYyv0dTA0++gWubBkTbe60Lnrucw5sx
 ZCTNtC3QZRUExdSwlg02dyw1nDuCmZd28C6Fz1spUR6vmfuJogWR1pQ7bN3cCiRDCZ6p
 Cd7Q==
X-Gm-Message-State: APuU4Z8L8KXSbXnDkStLVSvLEX2T5aAXw7UbttWZnGJCx0x3+hQ8C3xv
 w5/3doFhkldl8EkTCJO998PCzQlEq+AMGpX0MXLt9NhfBj4Kw9U5mX/0X9BumLjs7VN3ngQ+NKf
 DXg45
X-Gm-Gg: AZFdTZfEfClLwaAs1YaAV+acercIjvtLwXHtqoqp6qcE1jqT5XdmvUM62wt8WxsCpYn
 jEyrzhBDfUUEA/TG5gJ1EanljT3ayhrzcODcLXxEpUDeSTCk/22oU8xXwgLYN5/7YA4tCLyCbLj
 K5c6FtYDAZTqkdNDzMsaQZQ2CAcv8nQfna6WRQSn/x6a7hQDqkYvtsWwuekWR3uG7R+oLNhiZk7
 y+nsgDXvfqN73nZaQKroyAmr1EqGX8+j//3FOdV3msSvszFUbkvg4AHj5yfn5fM6KQRcmFN0kHv
 EBTur/rlFmGVSkWzNctE4AKRlpl6Mb+6MxD9/DfHz0Jmaqaj5D/r6Kla51gGF4nbQE8j3D+YWVq
 1UMCQbSfeXRXRcpPMRaDGbPvbPXSJCFG6gF/nQbAijt7Ht72kPfnSWXHl3+8W6EVH1Z1SmFDd41
 davaGgtlFgXAk2qz0LtaQdrstIIXoRa7Fqn4E4x98abUwKplJjfgL4MTnZRIFdpFROzWs3bVp4B
 hr9U/ffj+mnSBEoYXUi/7n633YRFkcDl/X8LnhTxGyQ2abfbSxaaPJvSolTUPkATPsjfVPiHjSr
 yV/881cp5lJx4s/++V/ZjGva7I/kMidmAQ==
X-Received: by 2002:a05:6820:1ca2:b0:71a:faaa:7f3 with SMTP id
 006d021491bc7-71c29a4a90fmr873882eaf.58.1796771603691; 
 Tue, 08 Dec 2026 15:13:23 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2ace1038sm768747eaf.14.2026.12.08.15.13.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:13:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 13/14] test: Fix test_basic file system tests
From: David Lechner <dlechner@baylibre.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: u-boot@lists.u-boot-project.org, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Tom Rini <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>, 
 Michal Simek <michal.simek@amd.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261204-qcheck_fix-v4-13-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
 <20261204-qcheck_fix-v4-13-3cdf2e164297@linaro.org>
Date: Tue, 08 Dec 2026 17:12:04 -0600
Message-Id: <179677152463.2112139.10329581746443278775.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=337; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=DIgRANQ6HqD4rXZ0pznbqnKG4qRpe5pgA2vaxFzfYWc=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGI7wwY6UPcXUJvep57ckx+T68MIjsCvFa5dpY
 0vE/DL+cCSJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxiO8BYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/A9ZoH/0m8YTDxXNpF4gk1JSndhLACtcLseY5jSRw+JyV
 hyKZes3UugLzqBUomcvirkkzeTemmKDzMlcrl4963ydzEDREIe0w13u3Zi73jfvLNe4klhMgBce
 0VRKitPnREKonnvUOX9/Z+CrHVMWjj1L1ckEqMiqrLgQDHtGWrtt5EGiFF5Rapu+GsgoxZWet/4
 v1U6Fqcgyu4+eMrcn7xNECw6kZMzaIrnaVChfHs1PnCrNDkZrpfz0GPSI/JiGgoZXZELEf9lgA7
 liGkI/BrdpWQJyzWjgglBq0g8wGj4Pq/HRreQF4OVucL1ToFb9OjmfITZ60MUxMbWdB2Ig1w5ZW
 zuhA=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 18:13:48 +0000, Andrew Goodbody <andrew.goodbody@linaro.org> wrote:
> Ensure that /sbin is on the path so that distributions that do not have
> it will still be able to successfully run these tests that need fsck.

Reviewed-by: David Lechner <dlechner@baylibre.com>

-- 
David Lechner <dlechner@baylibre.com>
