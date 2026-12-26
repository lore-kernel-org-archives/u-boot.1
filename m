Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0E6606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 04:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=J4srqqp7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0spgNSAw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1966C60628;
	Sat, 26 Dec 2026 04:40:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lEaIZkH5WR80; Sat, 26 Dec 2026 04:40:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2DDA660601
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798260008;
	b=F6GHaiyaa5bvBUGuJHDmUnOeYVFey/quwE+/MtCfa/oLUe1/p6dArl9zuBHz+uedO5ru
	 GK34rJcECR0dF00njUlAnEe/NfunW0Xko6tBVdrHnX7Q0nluWctLNm4ZrVvNp+5jc5EXk
	 XOoFguXMtysqWdLwPH69gaRK+pyud7Fgc79SCYJYKrjnDdOg6i403in2+p77bL3lt81ls
	 EzyilsXYBnSEZdKsWNX7K/PPPMkETfVtg+f3a+IuxAAgHx5j8kIxMfMoLmWsQsNo7vDBE
	 OfQ1FN3num3XplhuHVOI70EWbKYKK2ClVsvnDC4tZveyJPU8KE8SvKa9N/ZbXDgC8+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798260008;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=mMOt+9s1OjKOWyLXzGa7nYKGua1EX6Jif3QFvjDuohA=;
	b=nD+VJ05y8pQZg9U8AzE4mA8fwlWuHOSMTDK33zo1HF2/O8P23PCOgOKk63TSZ0uvnuBg
	 thGg2bqlaLS7jqOcGhnU5dDtCB/gX4MhpKQTRF2pOuHSYYuOMkCSnrJs33M5bYNNtZHK6
	 hwZJT7NCny3CivBTiaRzUEPkNeSKVmENXqRl9ZZWHLXnciiAM/YY2Cx573eOLfX//gh+j
	 aN3HqqQglW0+vC2Nghym5dUqXFBr/lz82Z1mE6oy6pSs3J/lsHOq5x40R89Yyf8SUjkJb
	 uYk416wBIum6zGzMXTvv48MAjyuQfYMwRQTIUQIVg85i5WMYGr/OkcMrB41a5l8RsbQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798260008;
	bh=mMOt+9s1OjKOWyLXzGa7nYKGua1EX6Jif3QFvjDuohA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J4srqqp7Z6uhR1CHphHKHY/DsvewEr+Dk3A0qu3mLAtNjsq7dMXePNybG8F76xMLb
	 fBFm1UKv31ipwKdW/fMqpV/RCx0UvQYnYEmsfJDyYINxhYZF3Bk8r56y5dH0Wa2yxj
	 oZwNqDWOt2MIG16jbHAOVlyFcBcjxdEfEybQh5T1MDjtGmA6nRT84b++BQ9JurG6nU
	 LVwrGhDS+LaW3NZokjuOCfdnFlbMur/u/CygTS3RhwwLzQTnKTtLDvXr3tnMki7J9A
	 JFVYR9GW2/W81NnuJR5vWETp+Sx4FFKigT6+18rieJ9UIAFgFcdYzIC4YadyJFa1bS
	 dRMeN8Gztd17A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2DDA660601;
	Sat, 26 Dec 2026 04:40:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DA68943
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 04:40:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D7AF1400A1
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 04:40:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GW6jQzFbQi87 for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 04:40:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1274840048
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52e; helo=mail-pg1-x52e.google.com;
 envelope-from=alan.tseng.cs@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=0spgNSAw
Received: from mail-pg1-x52e.google.com (mail-pg1-x52e.google.com
 [IPv6:2607:f8b0:4864:20::52e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1274840048
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 04:40:04 +0000 (UTC)
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-ce150734d53so1812367a12.0
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 20:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798260004; x=1798864804;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mMOt+9s1OjKOWyLXzGa7nYKGua1EX6Jif3QFvjDuohA=;
 b=0spgNSAwnOcB3VIr0l+BIfwH3bFCNnFZa90sT094ydWpYVY3DxoEuczhKeP8TuFccc
 bIPJ8Z48wUNH+OqdwAuRzdHO2SLGPsgEleOhKToi/5HU1K/XT3aTeHMxdbu0bZeFGr/c
 hXot/SfG5mqE/EdJPx6zJKlkkFB2h9IPPTUzY8nUf6xF/xCVVjKITwcQY7Ooi8STAE9h
 NH2cTDvTRdhYqVywVoNmUnSiOy6CME4/d2nSYliY/aId4r/iO1iGTXjU9FfGnNWpau/6
 gfu0eLULzx+uM8jMZj7CG7M7+6K6/pLWBhDyw/g6dFRwnKqTFP7oKjbAjA1rFIOkK3vE
 3Myg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798260004; x=1798864804;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mMOt+9s1OjKOWyLXzGa7nYKGua1EX6Jif3QFvjDuohA=;
 b=pQ87vzX9RXmur442XmdFGnU7IGH4f17AxFPIS+lW9Whl6FBO7FpftNz+cMUjAqR1ox
 1fLJvu+BJ3Biqp+F6Z+DRYiv2SHinNqyrSmW8egUzcoGFDSx4WW9tpHxL0l81TdKyBWf
 eGlGBVhkN91KiWyK96lodAlxkH5no6EcdEjDbwAxkI3LcWfio6PcgBs5rVsWjE5OsmCS
 rJURoS5P5wp1ZypFhx8dYpxZYkKIc12aSFfpMr0v7Hr8nKF6hQw6TfPmRe0yxE+usWtY
 8kAw6Aun22b1VycYz+eNnYNXfTgxMVLLT2fbFj7oQ5m5AuWoMkiTerUIVlBtPmOqeKWH
 quTw==
X-Forwarded-Encrypted: i=1;
 AL+hErFihioUAWi4YH4iHAxmg+14Mi994if7SqpSSKsXA/hKDmJZxbCpGTmgQTLlOx69i/bMaQnlPr8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHTNfZCPAKRnmmMuxATWH/HtZvwBaU2nE2Vp6cminwVLnRN8lD8
 GByDE2c41Tm0P9NPPsWYSfdPc65XzglfSRt0HNWA32y7gU1ZnxnZUniB
X-Gm-Gg: AZFdTZcb159gvjkmwaxWoeqR9XO7zbn47InqMW0Mob+5JfqxJzvBkJHUrWZU3AByXgS
 eSR0A+n5HEjIQ5C0S476ZICReNn7V9yUf2hIssdLSM24qc2VKR2thn7mNnIqKRJLQjS8xqNefhm
 GUfdEEEcEdf+I0yx7GM4TQLuJK2M6bYvgmFIwR7fDw8ieqCGpBsFH60WxMG6gM3frzTEgRkmcIm
 McWk7pfZa8fsZjuW6d7bAWYvpUiJl01mjE7VKUGEwFm0xu1uf6yNezclsn3rb+edKALUspftbf1
 TcOVJT2L11FYWGaIzrXjDQJ1gcvkxCw7QmXAQn6L7jiqefcB9hLcA271T0qkmw/DJgxMVuBvpiP
 M55qzdJqN732uiitoItE1CtYYpk71OzBzbqZCPuj4DrX2yOHsMVguAtAZClCBtxc9a61jXAsXXs
 iBCPIm3GgTIe1HUsG4RvKVgoYx3+hfVynopttvX8dDJPwoQyZsWwVbOt0at0b0PfPT+2HX5FFL6
 H2ChbMeRVV7SRR7nTO4sBH2Mt558fss+Jy/vZhnNZjvamZMjnGuoQ14BgV9fZesNRb0y491o7U/
 R6v7b3x0ZiDYJspULqgsYkRiL6KQp+7kWBdSGL/8jD1oxju2qad5R5gAf1A3/qVXBRo6MmBq8bw
 /3gAwAFXDHfSWGYgCG7JwsRy84IpuUEkPT4Eo/Wp5D8JgO+2caMsBJAZxfxXeqcyuCkqTLbxKtf
 3IMShBi8lM5jyfntWHJph2mxBaa2OfJw==
X-Received: by 2002:a17:90b:3c83:b0:3b4:9d6:5be3 with SMTP id
 98e67ed59e1d1-3bbbb48d68bmr11303589a91.11.1798260004017; 
 Fri, 25 Dec 2026 20:40:04 -0800 (PST)
Received: from alanhc-14700.tailb22ec2.ts.net
 (180-177-138-120.dynamic.kbronet.com.tw. [180.177.138.120])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6848067asm17050416a91.4.2026.12.25.20.40.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 20:40:03 -0800 (PST)
From: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
To: Yixun Lan <dlan@kernel.org>
Cc: E Shattow <e@freeshell.de>, Eric Chung <eric.chung@riscstar.com>,
 Guodong Xu <guodong.xu@linux.dev>, Raymond Mao <raymond.mao@riscstar.com>,
 u-boot-spacemit@groups.io, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] spacemit: k1: add Milk-V Jupiter
Date: Sat, 26 Dec 2026 12:40:00 +0800
Message-ID: <20261226044000.527373-1-alan.tseng.cs@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218221249-GKG253862@kernel.org>
References: <20261012151530.1564771-1-alan.tseng.cs@gmail.com>
 <5d323a11-da4e-4071-bdeb-ab5c03e8f85e@freeshell.de>
 <20261012231656.1769480-1-alan.tseng.cs@gmail.com>
 <20261218221249-GKG253862@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yixun,

On 12/18/26, Yixun Lan wrote:
> Would you send out a v2? let's target jupiter support for 'next' branch

Sent, based on next and tested on a Jupiter booting from an SD card:

https://lore.kernel.org/u-boot/20261226043802.525206-1-alan.tseng.cs@gmail.com/

I have not sent the bootph-pre-ram nodes to Linux yet, so v2 still
carries them in the u-boot.dtsi.

Thanks,
Hung-Chun
