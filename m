Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAA2606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 22:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gxjBaWeO;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pIzRbDDI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 561204062C;
	Mon,  7 Dec 2026 22:37:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RcJttfciuXLx; Mon,  7 Dec 2026 22:37:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A3A2240635
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796683068;
	b=m+HNvLofRUpshMTH3/RHVrvwc7BfxviLDdfffJr4sNWvjhENA9SRDOCVt8nRtSvzMTBQ
	 17/WL+DPfDXVndTDpLqPhIufhoURZj+ul0CgdUHsptTbsSF3u9iCwzVRv9uOjV1i9GsgM
	 ISsRSuaFS1b2ijaB6t3rAB1xaUiW0u5FYM5cJsyF7Ka001Spyvf5VcG0pzh4kWFlMM6U3
	 +zv2zCIZQ3renNYOIVOPpBiPAk4+NEBzKH32Wk9EiwBPn9j63Am/XNevCXkV11U/5hRGv
	 U8/TKrEYpYAWX7f+IW212mdkQ6+qPCO6Jwdq1ESM2zqjFAhFV7XR/JCVS/bH8JcDtOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796683068;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=084lDvnrX7AOr5KhCFlcxKZHSz3NLcCdVgFJOCL8P2k=;
	b=CvuQ6/mbwmtUG3NuvpAgU3PJ4dehoNHemzqrZurAh1GBVZmC2j1oaA0uwZ4nRwge0tCy
	 g8l+JWdD0quxuFfpcFqWij7bPTRgPLERr/45BlSp1Y3SAmzVWe18/Mq4NaBxKbdtngUyR
	 ww3sCXE6LRe/i95c3GfuV/UN9whOHOjj7Au3jLnL11f/m/3DAxe319TQPp6x4WX3UuI7R
	 sGX87MUMLn036L32Vp5tq+WtSYv1PoLuPQvN603+cg1ZbIW+7z90J80Lw64MoQJNuLlK2
	 CosR8CocacOOhwIIsrqDkNr7VU1PvxFGuxkb+4KBM3Sw+614MjsYsXXD2hFS+piGqVA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796683068;
	bh=084lDvnrX7AOr5KhCFlcxKZHSz3NLcCdVgFJOCL8P2k=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gxjBaWeO3k1XYUAc3NynPMUUTPeN1KPyIL0IBDWVTPIGHOsszJEW47jyh2esjMAlc
	 y7nzfNoPGrt93TQzJbqbZVHmR5R558mGjDvdbWB1QGrhKaGWFmYJPLsDcDYrq5x1Qj
	 fgBocXIjoDJaHY6P8GVy4e3dlQLvbc0uG3Lw3eX4VO7I93dPOwMYkdlv+203uAxkvh
	 xBi6eqhvQl2r7fpW/mVEFFGPfFnEmvykpmY7V7axqTtxSBEXpSkExW0S/pZ6B/Is7V
	 63kXEVXE1+Kt6aFkGGXp8jR+tkCWx4wMZq+rU1gwVeTAvJaZw6yatWxdt9+LgmK/l+
	 6LjfiSA8BgZsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A3A2240635;
	Mon,  7 Dec 2026 22:37:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D1422372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:37:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C2A4F401A3
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:37:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RToMPQWY_toi for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 22:37:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 18E304019E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::234"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::234; helo=mail-oi1-x234.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=pIzRbDDI
Received: from mail-oi1-x234.google.com (mail-oi1-x234.google.com
 [IPv6:2607:f8b0:4864:20::234])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 18E304019E
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:37:46 +0000 (UTC)
Received: by mail-oi1-x234.google.com with SMTP id
 5614622812f47-4c5d8c7f326so1631189b6e.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 14:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796683066; x=1797287866;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=084lDvnrX7AOr5KhCFlcxKZHSz3NLcCdVgFJOCL8P2k=;
 b=pIzRbDDItsbsp8kVzCT6ywxA5GrNNhmBHg5/4VbodSKLgZICrAHW9W3ievwQDwrRoO
 rrLlqody5pFs2tNTdidDZYDjbvryoMKF9gbRPsttt3atuBB4+DdpmfzZQ0R/JV0uViJV
 iHmw1RalByNNKAu0rJodZx4CdwkAf0oDJmHui8/DfHvp36bNOlTbefnvU3DrxCUZASum
 1hpvWufcu9mwNsHalOx9PeUzPaCoVm/pxd1xcACYBK6fFPFgbZ/hKOUyK3n7BWe/UUNU
 8C4UQ68cHLXe+5rfgvQ7W7qhjvwhzPl7SYvoli3sKOd+OjjjoeqkpGVUv/MOH5q/qN8j
 hHcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796683066; x=1797287866;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=084lDvnrX7AOr5KhCFlcxKZHSz3NLcCdVgFJOCL8P2k=;
 b=uYbb4vVccbmA6zDaiVcXSQ9lzTssBngHQFcJiHQPc9WoljN1+P/bAfSedTCBjHsDrm
 tpdy00Tc5E8j9XzjdGnHKxHG6nTVXWLCpzY4uhe9EzcPGcPJMv8dV02tdW714DUNsYXH
 Ky8+0jHqk7pqLisqxwN6+a2AhBAT2BYjnNnrzl2vdlyyqvPsHHKBeqNbmpHh9TuqKhnE
 Tt1havIliF9lUKQNTwj7+jRUByzkoj9Cmchj4vfWhiep4RWbiPlNtiqkNAQAHfPxwVU1
 GiRy0UAomkBDluhHY/OcVs6ZRNzTppHxV7L3m1oPvyqv/31QV1vcdLqf37OzQJcrDcU5
 g6Hg==
X-Forwarded-Encrypted: i=1;
 AL+hErFFxNi9CZYunX7OkojzCS+z13geOohv/f3mCEWS/4T3poiFDDPFyyUIihVS3ppB0DiqKfuXEWM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8MYjR5ei2mXsHWRa+WX3DA4EleOlfiu2jtUVnK8qt1SiNtKxh5
 4iTgk/FBJzNoEIX/n18vMj4kCYkIzlF5a7qmY4SRVuL0sDj9qX+Q0EaE7CUK9L9ypU0=
X-Gm-Gg: AZFdTZdkJVQvF30HqI0XbHrFxxcMwyrejXx2RGG7/3giSs/5bqsZCNzoMiQ4m5vIC04
 uYUy5HGi25CS66xtvAZlu28ECIzcF5HKp5kKyELVKGcdY6mAM/17EwnLy52klBxLQD1NwjrXyiI
 7G6rCKiSRULsxidXrOxrh2izl9I8k66Mzn/xCqYg0mVxs98aqPWI0493cCB+CExeLts1hlfnCMe
 GfWVc32FQ7uxXFi1PbtXACff3ve3jD21iw8e29DrP/NZ7awgwjOWhGMPnA0XDJkmirgkTRazIeF
 kAQEKBkThQIzzwXf9m8xKLnhfW434Iy1MNRvl7M46Ey9F1RdSUwGPFeNES2EWmAirxuRoSgco3y
 uvNmQ0WpcZUpsUu0xcMgsn48qFVhbYHhb/96bvMGrLa9CRd99HZoGlH2zJu/QHDkugOVjg7sMB4
 /gJk/pFeIpQFMu5QFV7mvu3Z5drpSJHHgzR/737NMRW+PenXk7rjb6x3ZOBAuIm4uvqEoRrG1XB
 /Ni8OysYSReZ9jJMO8snkHTZC9myaqcZOeHDilnSBS24vHqsBxisJVi/a5Gv89cFuDKVHtGKmBp
 PAx7sFbEFGdHpUGFKkS8sFXJ9GdAiQKfhqU=
X-Received: by 2002:a05:6808:151f:b0:579:293a:52ac with SMTP id
 5614622812f47-57f204229d9mr9673040b6e.9.1796683065902; 
 Mon, 07 Dec 2026 14:37:45 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f1f750f13sm8051312b6e.16.2026.12.07.14.37.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 14:37:44 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
To: GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 u-boot@lists.u-boot-project.org, Steffen Dirkwinkel <lists@steffen.cc>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Chris Chen <chris-qj.chen@mediatek.com>, 
 Julien Masson <jmasson@baylibre.com>, Johan Jonker <jbx6244@gmail.com>
In-Reply-To: <20261123-std-upstream-mt8188-spl-caches-v4-0-521e424fd1ad@beckhoff.com>
References: <20261123-std-upstream-mt8188-spl-caches-v4-0-521e424fd1ad@beckhoff.com>
Subject: Re: [PATCH v4 0/2] arm: mediatek: run SPL and pre-relocation
 U-Boot with caches
Message-Id: <179668302473.2113561.18090624610769382596.b4-ty@b4>
Date: Mon, 07 Dec 2026 16:37:04 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=888; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=FWCercM6Dja2YlFcxmroN2MlvQS7UXlJ+rBKiVwWVhI=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrFzUw3Vio8SABUqQ2DvaiUdHX6Og3Dv9a8Opgq
 D5MDry7V6qJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxc1MBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AH0QH/1kPfy/zlbAZhIyPRzwpWio6GKqu6RdPa4Byx1a
 EQbdZoXudBajRIh2qpMYWISIPH+Kgk82ld1qrJfcWzWn3iBuNk+hQzPJ13rn/ZcKZiP4L7jogKJ
 6Lx2x6X1yZPnAJT1GUl6Z/VmXbeb0wfwlXBKb5DGA/d4nfw3U+JS9vUpoDVai0uXs1BZgLnvUGc
 NRM89ROYSY/ocmz8An7NKXVNqSNyNIyZ0kJiEnXnTJ/O5CkrYGHNKSH2jAW9ynxpc642k0emV8+
 F7+gho06RCC+BHebEa306P8hu/rHnH5fDueTmTPH7EVAp26aizF6AK4QzAxyZHdydFeUciOCKoS
 69/k=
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 12:26:21 +0100, Steffen Dirkwinkel wrote:
> arm: mediatek: run SPL and pre-relocation U-Boot with caches
> 
> Running u-boot without caches is slow, especially if using rsa
> signatures. This series turns the caches in u-boot spl and proper on
> early.
> 
> Measured on an MT8370 module (Beckhoff SM0101, not upstream yet) with TF-A
> BL2 as DDR loader and SPL loading a 2.7 MB FIT (BL31, OP-TEE, U-Boot,
> SHA-256 hashes) from SPI NOR:
> 
> [...]

Applied to mediatek-for-next, thanks!

I made a small tweak to `#include <asm/u-boot-arm.h>` for cleanup_before_linux().

[1/2] arm: mediatek: enable the caches in SPL
      commit: 230329e6ea31b7ff3d4ac05e1fbbe9c87a1d7f66
[2/2] arm: mediatek: run board_init_f() with the caches on
      commit: f9a98960e4d9cff54b5817591bcf9d1fd56f5292

Best regards,
-- 
David Lechner <dlechner@baylibre.com>

