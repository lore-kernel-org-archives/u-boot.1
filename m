Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFEF606A329
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bmqWrDQW;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Pg+WEXje
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4C0F840C61;
	Wed,  9 Dec 2026 20:23:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f9puSU1COh03; Wed,  9 Dec 2026 20:23:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 892EE40D0B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796847823;
	b=mJONdVa/jWLepLQsvfPklhpKE39GW/Dch+cdFgiBvWJYVak88nr/K2eBnM0q7AOgRuqI
	 8r614EbY4ZjINZsGjvNBcptleiC3qkVR1FOJRi/DgdKMk2z8U8NolGc9wwXTLUb79/zbz
	 TRnRAUieu6CKQuyrzkhc6Azu/q1G6Wvxs1ulrzMwfGwgapq3QXE241P+9Kw3PgBlAQ1kF
	 J1aFfXU8+gtexfyGFD3qViYOpawQpXBvJPlbCuPQv5TUKqKAK4l0IoUPQ4uag9u8bvfuY
	 6jnpQ1Uxt4qq4CxwC26lXk+2WWGgJof+hptaplfZwNwpjWqFFO8RRRpSS+o1b00a7DQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796847823;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=D5XwJnEYB2MpKRC6ICAfkgvvAi2zF1SRoGH04MSqIek=;
	b=iwBVWpRCp3MEpF1Lgz5HHEKC54G2PL2bnU+lKxgmmaH/TpByg59vwdWhEbkxRlOwftEY
	 rLYizp+Mj58ycgRoH8+2yNGLE+9KaQVebT9kqJGpRGnWDkJqLjWk3iTLvvqDTYTnEg2Lv
	 if1j5asN2zGfxYQy3nI1Fk//iwY4GHq/xojoRCzJIEIJkVWU2bFL+AeI9dQZl3E7ZpNgt
	 MFWt2o1+WRnUWefVc8k0iC9ibVNR+6lZikjiiLhpf99+v7n6fnll3iTJZzA+PXBy+ikhD
	 Ikmf9ScQNUQN9yi2RcGwz0yB6QxAOlt+Vht4LbdQ7Vkh2B4JbdJW4eqi7RsB/Fh1Zow==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796847823;
	bh=D5XwJnEYB2MpKRC6ICAfkgvvAi2zF1SRoGH04MSqIek=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bmqWrDQW5abGymRMKd5KiCJpQ6eKiCDaYIHBmpFVPUnaZolZw0Dp+PsuCq3P/Re2p
	 EcXt2+7C21J2GmDTeRdk4NKjIo63tFUKcDZR6Rm210gK18lLTZxis0kmFK6JlZ/LT8
	 DmEFMkYKIIgulsHJky2DVgJ+0n/DAPs+wePhodqKkWbb/BodkATsSh682C/YpmNsMI
	 h8n+MPnlzHdDcBCQaqdPoDuNkeU5kjbUtdWDL8nuivVQZHjkWERp02Hum6UaU0S4hw
	 viGdy0uu/GdykdIVB9Oa63RD76FBT7uU+Jsk8QCrFZy45YTHsmeawu22Z5JZ2kQsgA
	 pOnsbSHtzcRXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 892EE40D0B;
	Wed,  9 Dec 2026 20:23:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 64A7225E
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 56D9660DE6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XwS8L6e82vZv for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:23:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ECC6060DE2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=casey.connolly@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=Pg+WEXje
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ECC6060DE2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:34 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bc1b6e4ef0so155825e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847813; x=1797452613;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D5XwJnEYB2MpKRC6ICAfkgvvAi2zF1SRoGH04MSqIek=;
 b=Pg+WEXje2fhl5nuFfx/nd906RpdAbBustbDIRLvOu54XZv9PJ6ttKPH8+5bmYSqIAj
 NEn2Xltj+NtZTH5ptEXaYYNQuJvgqGH9wd/3LB83mi1i0UETWgtkpWq/I15VG0srA8P5
 XnerN9OwIybPU6ghtvMaqbdEwc8SsBfzMOjXuV42ColZYlYpMBFBOimbHMVT4d1Mwe8k
 SYhauQZhVQjiDUrFG/oCnPsb/DO7rgOROetg9nQDNQEftJaSdQKKaaj9sfDi87ns1q+/
 I5Bx6iOzZNa6EWYk48UsBTasRaJLwa7xAdfs43IecI7P+Zfp8o7ijF9zgr4gVnrYslcP
 NAhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847813; x=1797452613;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=D5XwJnEYB2MpKRC6ICAfkgvvAi2zF1SRoGH04MSqIek=;
 b=Ke39lsu+wEPDO7csFVFEBuFM9l/jemDDhBJnJJuS9bXWRUDlwGDdVTNES9YlhWYYY5
 694ycfebeYrOM1D46I+UzELghIcXOYgIW3PAXg05OeMEodyMvllpI30U7jNfU3CvgZXQ
 bhLZoe/T/yHVdzqa9q+SSIhWm6vA0mo+bKV/b/zfrcjRN2Qs18ircMfmO8Q2SVRdJJMH
 wu96kpd+4kYYLreQvUN54QOt6TptOWhLvo91ovRIgMC0TtSyj2+2uZHdcEz1UOKfjcBY
 c2MQDAR2/g1hnvKbkZEdx0yBOuYV284/JKTuuhPTq5gOeTAiHmc+K7oIfKwmhNFhhID4
 lvMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGcJw6UirgAZbiy2BeRxwHs9uOoh3c6Z4jL0l9zvpiyxbmcyMJk5Cf/n4BRtiqiF6QPKpWsCLE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/jlWlJoONv+7IGZ3SUCx3+kR49/znXKWckJGo8icHdrFRR3ndz
 iSU6tjVVyPYzfBiJotI4k+pGihveq/g7u22Aq3JWxMh9Wf94P5aDf1K3sfW8JUPS5RM=
X-Gm-Gg: AZFdTZerBv3T6lOOCMVJUV1jjrnqhgPbWyVXZIy2SSK4Q0LCnjSuZz1bYaeLHVn+Cug
 dQ/hO5iHhLginTJSP8ENbaDe5iadCx73859cKglWTH3qeoYueQt3DXuoDksJO8ZdUzY+LponUBQ
 sZnyubtgQwSQWZf158liZuzwsBcvA7JBliR2uYlGTuMcDHHEOS3MRXFtGWMwk1jIuMxXHgbOoEV
 +48ISVHZWBTCaucLUtIw0NJB4diFcijcKxwvS+q9MIea73esKCB1W8Rdtep9CJGcgLUeuxZx4o4
 U+t3u0KBXLRdqkl5xAdIkmpiWjCFeDfcF3tDyKv/Nt/XAyCjqBsSlDeQaPuaYztDJWUNDG0X6o7
 uxzeiE5DvEPM23H9S9c/xjgv+pc2QtvOiwkLz7vU1EnuXmfRxw1p35AGTViTmnaMyBvdC5L2t8j
 cwliuyByyzfcTjC9ns/DDbM/RAw0M1D5P7iWJgDbxzFT9iSSnZVSelFNC13J1UrWHPYLMwf3CEz
 ZlzodHv6Qiu0d1MYIZ5sqcWHjmnsoICXWx2WFdMP2ge+PzD5OfoED1nhcJKEzKfwoJ2oYQmr58g
 ORQ+TO2O5d8p7hzxhR6Ub/5gS16OBMmPewIt2Df0LRSzGmLdZA93IZhfxQ==
X-Received: by 2002:a05:600d:12:b0:4a7:9006:b176 with SMTP id
 5b1f17b1804b1-4bc0ed2ffaemr55514095e9.7.1796847812256; 
 Wed, 09 Dec 2026 12:23:32 -0800 (PST)
Received: from toyger.tail248178.ts.net
 ([2a0a:ef40:13a6:7601:aa3e:e0e0:c114:a058])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029007665sm8913786f8f.38.2026.12.09.12.23.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:23:31 -0800 (PST)
From: Casey Connolly <casey.connolly@linaro.org>
Date: Wed, 09 Dec 2026 20:23:15 +0000
Subject: [PATCH v3 07/11] clk: rename clk_ops to clk_ops_uboot
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-casey-ccf-clk-prep-v3-7-ed8c4cf6fe1f@linaro.org>
References: <20261209-casey-ccf-clk-prep-v3-0-ed8c4cf6fe1f@linaro.org>
In-Reply-To: <20261209-casey-ccf-clk-prep-v3-0-ed8c4cf6fe1f@linaro.org>
To: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, u-boot-amlogic@groups.io, 
 u-boot-qcom@groups.io
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=138049;
 i=casey.connolly@linaro.org; h=from:subject:message-id;
 bh=ZLK5WrCKpNVRy0qW9dvfnNTWiK06onUD6NCFgPlpUgU=;
 b=owEBiQJ2/ZANAwAKAQWDMSsZX2S2AcsmYgBrGbi33OYE9CfsA+8Cw3/s5n077iz+Cc2AxRjlU
 4NBI0RckceJAk8EAAEKADkWIQS2UaFGPGq+0GkMVc0FgzErGV9ktgUCaxm4txsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwzLDIACgkQBYMxKxlfZLaUMQ//acV0QWR9LzK99+nwDHa26MdAG60nRMr
 xUacArTWoOU9KF35bEovHdamtxWa7+R/KkSB/4UXJUmVC6G0TLEgamPBeVktz4UQWa2gRMR7UbO
 F/zgIYGXpPbu3kr+u2Yy95gr4O/Pje34T2f/h8mnWyjsWvuHq3xgc0Y0KFEW8LQBHgbOOOuTT55
 JFpFG35p07S73eHMv/j/lJUX94uSVW7mOF+WiOi/f51+epSJJ8sP2R6RdWLoo9qoJ6awEqxGoYl
 yQzdJPukcfGtcZv4l3uKIcufvBwSCJqi3mabI+LHh3qi1quJZOo6SoS1MlMceRJM/7n07A1Ngsx
 E+p37sONpQpz7OaIn3iHJh8v93kYwQVnrYRDO61YkkCzS9to0qwDZWP+Mv9hRsKE2cprCJUP2Sg
 omwgYT9flhvdkTLbIa5fBZ1PZJZMqcgsPZnVH6TfzBh39ETmyCUiQTA7FHlLoZyd8MhOuV3HX4Y
 9QHQH1Dhw+mKQ5rxIlmzokRXZbikw1b1TE5JjgK+q7MCQanDgDp7+Rj5FbIOV2weBjvN52uVLQD
 pZBB74ylN8HiKtiIXDh4r4lwvOxIzCO2dWoLTccUIZrNe45cL00UArsPjc6m/jBF+WvTIWH/PYO
 eTr6V53CEr5Nlzuk0l6CWjrVgVkKNIrTkI3/K1N6Ytvpx/ps5dvQ=
X-Developer-Key: i=casey.connolly@linaro.org; a=openpgp;
 fpr=83B24DA7FE145076BC38BB250CD904EB673A7C47
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation for supporting full CCF, rename U-Boot's clk_ops
to clk_ops_uboot, these ops are specific to UCLASS_CLK and are too
incompatible with full CCF, which has its own struct clk_ops. This is
a pure rename.

This patch was generated with:

    git grep -lw 'struct clk_ops' -- ':!arch/arm/cpu/armv7/bcm281xx/' | \
        xargs sed -i 's/\bstruct clk_ops\b/struct clk_ops_uboot/g'

arch/arm/cpu/armv7/bcm281xx has its own unrelated struct clk_ops, so it
is excluded.

Signed-off-by: Casey Connolly <casey.connolly@linaro.org>
---
 cmd/clk.c                                     |  2 +-
 drivers/clk/adi/clk-adi-pll.c                 |  2 +-
 drivers/clk/adi/clk-shared.c                  |  2 +-
 drivers/clk/adi/clk.h                         |  2 +-
 drivers/clk/airoha/clk-airoha.c               |  2 +-
 drivers/clk/altera/clk-agilex.c               |  2 +-
 drivers/clk/altera/clk-agilex5.c              |  2 +-
 drivers/clk/altera/clk-arria10.c              |  2 +-
 drivers/clk/altera/clk-mem-n5x.c              |  2 +-
 drivers/clk/altera/clk-n5x.c                  |  2 +-
 drivers/clk/altera/clk-s10.c                  |  2 +-
 drivers/clk/aspeed/clk_ast2500.c              |  2 +-
 drivers/clk/aspeed/clk_ast2600.c              |  2 +-
 drivers/clk/aspeed/clk_ast2700.c              |  4 ++--
 drivers/clk/at91/clk-generic.c                |  2 +-
 drivers/clk/at91/clk-main.c                   |  8 ++++----
 drivers/clk/at91/clk-master.c                 |  6 +++---
 drivers/clk/at91/clk-peripheral.c             |  4 ++--
 drivers/clk/at91/clk-programmable.c           |  2 +-
 drivers/clk/at91/clk-sam9x60-pll.c            |  6 +++---
 drivers/clk/at91/clk-sam9x60-usb.c            |  2 +-
 drivers/clk/at91/clk-system.c                 |  2 +-
 drivers/clk/at91/clk-utmi.c                   |  4 ++--
 drivers/clk/at91/compat.c                     | 22 +++++++++++-----------
 drivers/clk/at91/pmc.c                        |  2 +-
 drivers/clk/at91/pmc.h                        |  2 +-
 drivers/clk/at91/sckc.c                       |  4 ++--
 drivers/clk/basic/clk_fixed_factor.c          |  2 +-
 drivers/clk/basic/clk_fixed_rate.c            |  4 ++--
 drivers/clk/basic/clk_sandbox.c               |  2 +-
 drivers/clk/clk-cdce9xx.c                     |  2 +-
 drivers/clk/clk-gpio.c                        |  2 +-
 drivers/clk/clk-hsdk-cgu.c                    |  2 +-
 drivers/clk/clk-renesas-pcie.c                |  2 +-
 drivers/clk/clk-stub.c                        |  2 +-
 drivers/clk/clk-uclass.c                      | 22 +++++++++++-----------
 drivers/clk/clk-xlnx-clock-wizard.c           |  2 +-
 drivers/clk/clk_bcm6345.c                     |  2 +-
 drivers/clk/clk_boston.c                      |  2 +-
 drivers/clk/clk_k210.c                        |  2 +-
 drivers/clk/clk_octeon.c                      |  2 +-
 drivers/clk/clk_pic32.c                       |  2 +-
 drivers/clk/clk_scmi.c                        |  2 +-
 drivers/clk/clk_versaclock.c                  | 14 +++++++-------
 drivers/clk/clk_versal.c                      |  2 +-
 drivers/clk/clk_vexpress_osc.c                |  2 +-
 drivers/clk/clk_zynq.c                        |  2 +-
 drivers/clk/clk_zynqmp.c                      |  2 +-
 drivers/clk/exynos/clk-exynos7420.c           |  6 +++---
 drivers/clk/exynos/clk-pll.c                  |  4 ++--
 drivers/clk/exynos/clk.h                      |  2 +-
 drivers/clk/ics8n3qv01.c                      |  2 +-
 drivers/clk/imx/clk-composite-8m.c            |  4 ++--
 drivers/clk/imx/clk-composite-93.c            |  2 +-
 drivers/clk/imx/clk-frac-pll.c                |  2 +-
 drivers/clk/imx/clk-fracn-gppll.c             |  2 +-
 drivers/clk/imx/clk-gate-93.c                 |  2 +-
 drivers/clk/imx/clk-gate2.c                   |  2 +-
 drivers/clk/imx/clk-imx6q.c                   |  2 +-
 drivers/clk/imx/clk-imx6ul.c                  |  2 +-
 drivers/clk/imx/clk-imx8.c                    |  2 +-
 drivers/clk/imx/clk-imxrt1020.c               |  2 +-
 drivers/clk/imx/clk-imxrt1170.c               |  2 +-
 drivers/clk/imx/clk-pfd.c                     |  2 +-
 drivers/clk/imx/clk-pll14xx.c                 |  4 ++--
 drivers/clk/imx/clk-pllv3.c                   | 10 +++++-----
 drivers/clk/intel/clk_intel.c                 |  2 +-
 drivers/clk/mediatek/clk-mtk.c                |  4 ++--
 drivers/clk/mediatek/clk-mtk.h                |  2 +-
 drivers/clk/meson/a1.c                        |  2 +-
 drivers/clk/meson/axg-ao.c                    |  2 +-
 drivers/clk/meson/axg.c                       |  2 +-
 drivers/clk/meson/clk-measure.c               |  2 +-
 drivers/clk/meson/g12a-ao.c                   |  2 +-
 drivers/clk/meson/g12a.c                      |  2 +-
 drivers/clk/meson/gxbb.c                      |  2 +-
 drivers/clk/meson/s4.c                        |  2 +-
 drivers/clk/microchip/mpfs_clk_cfg.c          |  2 +-
 drivers/clk/microchip/mpfs_clk_msspll.c       |  2 +-
 drivers/clk/microchip/mpfs_clk_periph.c       |  2 +-
 drivers/clk/mpc83xx_clk.c                     |  2 +-
 drivers/clk/mtmips/clk-mt7620.c               |  2 +-
 drivers/clk/mtmips/clk-mt7621.c               |  2 +-
 drivers/clk/mtmips/clk-mt7628.c               |  2 +-
 drivers/clk/mvebu/armada-37xx-periph.c        |  2 +-
 drivers/clk/mvebu/armada-37xx-tbg.c           |  2 +-
 drivers/clk/nuvoton/clk_npcm.c                |  2 +-
 drivers/clk/nuvoton/clk_npcm.h                |  2 +-
 drivers/clk/owl/clk_owl.c                     |  2 +-
 drivers/clk/qcom/clock-milos.c                |  4 ++--
 drivers/clk/qcom/clock-qcom.c                 |  2 +-
 drivers/clk/qcom/clock-rpmh.c                 |  2 +-
 drivers/clk/qcom/clock-sm8550.c               |  2 +-
 drivers/clk/qcom/clock-sm8650.c               |  2 +-
 drivers/clk/qcom/clock-x1e80100.c             |  2 +-
 drivers/clk/renesas/clk-rcar-gen2.c           |  2 +-
 drivers/clk/renesas/clk-rcar-gen3.c           |  2 +-
 drivers/clk/renesas/compound-clock.c          |  2 +-
 drivers/clk/renesas/r8a78000-cpg.c            |  4 ++--
 drivers/clk/renesas/r9a06g032-clocks.c        |  2 +-
 drivers/clk/renesas/rcar-gen2-cpg.h           |  2 +-
 drivers/clk/renesas/rcar-gen3-cpg.h           |  2 +-
 drivers/clk/renesas/rzg2l-cpg.c               |  2 +-
 drivers/clk/rockchip/clk_px30.c               |  4 ++--
 drivers/clk/rockchip/clk_rk3036.c             |  2 +-
 drivers/clk/rockchip/clk_rk3066.c             |  2 +-
 drivers/clk/rockchip/clk_rk3128.c             |  2 +-
 drivers/clk/rockchip/clk_rk3188.c             |  2 +-
 drivers/clk/rockchip/clk_rk322x.c             |  2 +-
 drivers/clk/rockchip/clk_rk3288.c             |  2 +-
 drivers/clk/rockchip/clk_rk3308.c             |  2 +-
 drivers/clk/rockchip/clk_rk3328.c             |  2 +-
 drivers/clk/rockchip/clk_rk3368.c             |  2 +-
 drivers/clk/rockchip/clk_rk3399.c             |  4 ++--
 drivers/clk/rockchip/clk_rk3506.c             |  2 +-
 drivers/clk/rockchip/clk_rk3528.c             |  2 +-
 drivers/clk/rockchip/clk_rk3568.c             |  4 ++--
 drivers/clk/rockchip/clk_rk3576.c             |  2 +-
 drivers/clk/rockchip/clk_rk3588.c             |  4 ++--
 drivers/clk/rockchip/clk_rv1108.c             |  2 +-
 drivers/clk/rockchip/clk_rv1126.c             |  4 ++--
 drivers/clk/sifive/sifive-prci.c              |  2 +-
 drivers/clk/sophgo/clk-cv1800b.c              |  2 +-
 drivers/clk/sophgo/clk-ip.c                   | 18 +++++++++---------
 drivers/clk/sophgo/clk-ip.h                   | 18 +++++++++---------
 drivers/clk/sophgo/clk-pll.c                  |  4 ++--
 drivers/clk/sophgo/clk-pll.h                  |  4 ++--
 drivers/clk/spacemit/clk-k1.c                 |  2 +-
 drivers/clk/spacemit/clk-k3.c                 |  2 +-
 drivers/clk/spacemit/clk_ddn.c                |  2 +-
 drivers/clk/spacemit/clk_mix.c                | 18 +++++++++---------
 drivers/clk/spacemit/clk_pll.c                |  4 ++--
 drivers/clk/starfive/clk-jh7110-pll.c         |  2 +-
 drivers/clk/starfive/clk.h                    |  2 +-
 drivers/clk/stm32/clk-stm32-core.c            | 18 +++++++++---------
 drivers/clk/stm32/clk-stm32-core.h            |  2 +-
 drivers/clk/stm32/clk-stm32f.c                |  2 +-
 drivers/clk/stm32/clk-stm32h7.c               |  2 +-
 drivers/clk/stm32/clk-stm32mp1.c              |  2 +-
 drivers/clk/sunxi/clk_sun6i_rtc.c             |  2 +-
 drivers/clk/sunxi/clk_sunxi.c                 |  2 +-
 drivers/clk/tegra/tegra-car-clk.c             |  2 +-
 drivers/clk/tegra/tegra186-clk.c              |  2 +-
 drivers/clk/thead/clk-th1520-ap.c             |  6 +++---
 drivers/clk/ti/clk-am3-dpll-x2.c              |  2 +-
 drivers/clk/ti/clk-am3-dpll.c                 |  2 +-
 drivers/clk/ti/clk-ctrl.c                     |  2 +-
 drivers/clk/ti/clk-divider.c                  |  2 +-
 drivers/clk/ti/clk-gate.c                     |  2 +-
 drivers/clk/ti/clk-k3-pll.c                   |  2 +-
 drivers/clk/ti/clk-k3.c                       |  4 ++--
 drivers/clk/ti/clk-mux.c                      |  2 +-
 drivers/clk/ti/clk-sci.c                      |  2 +-
 drivers/clk/uccf/clk-composite.c              | 18 +++++++++---------
 drivers/clk/uccf/clk-divider.c                |  2 +-
 drivers/clk/uccf/clk-fixed-factor.c           |  2 +-
 drivers/clk/uccf/clk-gate.c                   |  2 +-
 drivers/clk/uccf/clk-mux.c                    |  2 +-
 drivers/clk/uccf/clk.c                        |  2 +-
 drivers/clk/uccf/clk_sandbox_uccf.c           |  6 +++---
 drivers/clk/uniphier/clk-uniphier-core.c      |  2 +-
 drivers/phy/cadence/phy-cadence-sierra.c      |  2 +-
 drivers/phy/cadence/phy-cadence-torrent.c     |  2 +-
 drivers/phy/mediatek/phy-mtk-hdmi.h           |  2 +-
 drivers/phy/mediatek/phy-mtk-mipi-dsi.h       |  2 +-
 drivers/phy/phy-stm32-usbphyc.c               |  2 +-
 drivers/phy/phy-ti-am654.c                    |  2 +-
 drivers/phy/rockchip/phy-rockchip-inno-usb2.c |  2 +-
 drivers/phy/ti/phy-j721e-wiz.c                |  6 +++---
 drivers/power/domain/imx8mp-hsiomix.c         |  2 +-
 include/clk-uclass.h                          |  4 ++--
 include/linux/clk-provider.h                  | 24 ++++++++++++------------
 172 files changed, 289 insertions(+), 289 deletions(-)

diff --git a/cmd/clk.c b/cmd/clk.c
index 3c816a41730f..3806b09d9c44 100644
--- a/cmd/clk.c
+++ b/cmd/clk.c
@@ -57,9 +57,9 @@ static void show_clks(struct udevice *dev, int depth, int last_flag)
 
 static int soc_clk_dump(void)
 {
 	struct udevice *dev;
-	const struct clk_ops *ops;
+	const struct clk_ops_uboot *ops;
 
 	printf(" Rate               Usecnt      Name\n");
 	printf("------------------------------------------\n");
 
diff --git a/drivers/clk/adi/clk-adi-pll.c b/drivers/clk/adi/clk-adi-pll.c
index 34818cb1af00..44fc8842e758 100644
--- a/drivers/clk/adi/clk-adi-pll.c
+++ b/drivers/clk/adi/clk-adi-pll.c
@@ -48,9 +48,9 @@ static unsigned long sc5xx_cgu_pll_get_rate(struct clk *clk)
 		return parent_rate * m * 2;
 	return parent_rate * m;
 }
 
-static const struct clk_ops clk_sc5xx_cgu_pll_ops = {
+static const struct clk_ops_uboot clk_sc5xx_cgu_pll_ops = {
 	.get_rate = sc5xx_cgu_pll_get_rate,
 };
 
 struct clk *sc5xx_cgu_pll(const char *name, const char *parent_name,
diff --git a/drivers/clk/adi/clk-shared.c b/drivers/clk/adi/clk-shared.c
index dfd9dcb071b4..7376b9b5668d 100644
--- a/drivers/clk/adi/clk-shared.c
+++ b/drivers/clk/adi/clk-shared.c
@@ -38,9 +38,9 @@ static int adi_disable(struct clk *clk)
 	//Not yet implemented
 	return 0;
 }
 
-const struct clk_ops adi_clk_ops = {
+const struct clk_ops_uboot adi_clk_ops = {
 	.set_rate = adi_set_rate,
 	.get_rate = adi_get_rate,
 	.enable = adi_enable,
 	.disable = adi_disable,
diff --git a/drivers/clk/adi/clk.h b/drivers/clk/adi/clk.h
index acd4e384746c..01e600b76a30 100644
--- a/drivers/clk/adi/clk.h
+++ b/drivers/clk/adi/clk.h
@@ -64,9 +64,9 @@
 #define CDU_MUX_SHIFT 1
 #define CDU_MUX_WIDTH 2
 #define CDU_EN_BIT 0
 
-extern const struct clk_ops adi_clk_ops;
+extern const struct clk_ops_uboot adi_clk_ops;
 
 struct clk *sc5xx_cgu_pll(const char *name, const char *parent_name,
 			  void __iomem *base, u8 shift, u8 width, u32 m_offset, bool half_m);
 
diff --git a/drivers/clk/airoha/clk-airoha.c b/drivers/clk/airoha/clk-airoha.c
index f7c402616bed..9aa360324e39 100644
--- a/drivers/clk/airoha/clk-airoha.c
+++ b/drivers/clk/airoha/clk-airoha.c
@@ -647,9 +647,9 @@ apply:
 
 	return rate;
 }
 
-const struct clk_ops airoha_clk_ops = {
+const struct clk_ops_uboot airoha_clk_ops = {
 	.enable = airoha_clk_enable,
 	.disable = airoha_clk_disable,
 	.get_rate = airoha_clk_get_rate,
 	.set_rate = airoha_clk_set_rate,
diff --git a/drivers/clk/altera/clk-agilex.c b/drivers/clk/altera/clk-agilex.c
index 426f400159c8..917989db33c3 100644
--- a/drivers/clk/altera/clk-agilex.c
+++ b/drivers/clk/altera/clk-agilex.c
@@ -783,9 +783,9 @@ static int socfpga_clk_of_to_plat(struct udevice *dev)
 
 	return 0;
 }
 
-static struct clk_ops socfpga_clk_ops = {
+static struct clk_ops_uboot socfpga_clk_ops = {
 	.enable		= socfpga_clk_enable,
 	.disable	= socfpga_clk_disable,
 	.get_rate	= socfpga_clk_get_rate,
 };
diff --git a/drivers/clk/altera/clk-agilex5.c b/drivers/clk/altera/clk-agilex5.c
index 92b91a9dfc8d..0bd7b2586f98 100644
--- a/drivers/clk/altera/clk-agilex5.c
+++ b/drivers/clk/altera/clk-agilex5.c
@@ -732,9 +732,9 @@ static int socfpga_clk_of_to_plat(struct udevice *dev)
 
 	return 0;
 }
 
-static struct clk_ops socfpga_clk_ops = {
+static struct clk_ops_uboot socfpga_clk_ops = {
 	.enable		= socfpga_clk_enable,
 	.get_rate	= socfpga_clk_get_rate,
 };
 
diff --git a/drivers/clk/altera/clk-arria10.c b/drivers/clk/altera/clk-arria10.c
index 081f8f2b7aae..a03e888c7b7d 100644
--- a/drivers/clk/altera/clk-arria10.c
+++ b/drivers/clk/altera/clk-arria10.c
@@ -169,9 +169,9 @@ static ulong socfpga_a10_clk_get_rate(struct clk *clk)
 
 	return rate;
 }
 
-static struct clk_ops socfpga_a10_clk_ops = {
+static struct clk_ops_uboot socfpga_a10_clk_ops = {
 	.enable		= socfpga_a10_clk_enable,
 	.disable	= socfpga_a10_clk_disable,
 	.get_rate	= socfpga_a10_clk_get_rate,
 };
diff --git a/drivers/clk/altera/clk-mem-n5x.c b/drivers/clk/altera/clk-mem-n5x.c
index 149e3016dd3b..209778b2b2d3 100644
--- a/drivers/clk/altera/clk-mem-n5x.c
+++ b/drivers/clk/altera/clk-mem-n5x.c
@@ -113,9 +113,9 @@ static int socfpga_mem_clk_of_to_plat(struct udevice *dev)
 
 	return 0;
 }
 
-static struct clk_ops socfpga_mem_clk_ops = {
+static struct clk_ops_uboot socfpga_mem_clk_ops = {
 	.enable		= socfpga_mem_clk_enable
 };
 
 static const struct udevice_id socfpga_mem_clk_match[] = {
diff --git a/drivers/clk/altera/clk-n5x.c b/drivers/clk/altera/clk-n5x.c
index 6fdc4e11baa6..d7a57d0436a1 100644
--- a/drivers/clk/altera/clk-n5x.c
+++ b/drivers/clk/altera/clk-n5x.c
@@ -591,9 +591,9 @@ static int socfpga_clk_of_to_plat(struct udevice *dev)
 
 	return 0;
 }
 
-static struct clk_ops socfpga_clk_ops = {
+static struct clk_ops_uboot socfpga_clk_ops = {
 	.enable		= socfpga_clk_enable,
 	.disable	= socfpga_clk_disable,
 	.get_rate	= socfpga_clk_get_rate,
 };
diff --git a/drivers/clk/altera/clk-s10.c b/drivers/clk/altera/clk-s10.c
index 20de98cdbe94..cf1ec9bcec4f 100644
--- a/drivers/clk/altera/clk-s10.c
+++ b/drivers/clk/altera/clk-s10.c
@@ -593,9 +593,9 @@ static int socfpga_clk_of_to_plat(struct udevice *dev)
 
 	return 0;
 }
 
-static struct clk_ops socfpga_clk_ops = {
+static struct clk_ops_uboot socfpga_clk_ops = {
 	.enable		= socfpga_clk_enable,
 	.disable	= socfpga_clk_disable,
 	.get_rate	= socfpga_clk_get_rate,
 };
diff --git a/drivers/clk/aspeed/clk_ast2500.c b/drivers/clk/aspeed/clk_ast2500.c
index 63f4f5b1478f..820e20e1219b 100644
--- a/drivers/clk/aspeed/clk_ast2500.c
+++ b/drivers/clk/aspeed/clk_ast2500.c
@@ -533,9 +533,9 @@ static int ast2500_clk_enable(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops ast2500_clk_ops = {
+static const struct clk_ops_uboot ast2500_clk_ops = {
 	.get_rate = ast2500_clk_get_rate,
 	.set_rate = ast2500_clk_set_rate,
 	.enable = ast2500_clk_enable,
 };
diff --git a/drivers/clk/aspeed/clk_ast2600.c b/drivers/clk/aspeed/clk_ast2600.c
index c611cd211c8e..6c29c5d65486 100644
--- a/drivers/clk/aspeed/clk_ast2600.c
+++ b/drivers/clk/aspeed/clk_ast2600.c
@@ -1160,9 +1160,9 @@ static void ast2600_clk_dump(struct udevice *dev)
 	return 0;
 }
 #endif
 
-static const struct clk_ops ast2600_clk_ops = {
+static const struct clk_ops_uboot ast2600_clk_ops = {
 	.get_rate = ast2600_clk_get_rate,
 	.set_rate = ast2600_clk_set_rate,
 	.enable = ast2600_clk_enable,
 #if IS_ENABLED(CONFIG_CMD_CLK)
diff --git a/drivers/clk/aspeed/clk_ast2700.c b/drivers/clk/aspeed/clk_ast2700.c
index a18047b9f5d5..75915d3785f6 100644
--- a/drivers/clk/aspeed/clk_ast2700.c
+++ b/drivers/clk/aspeed/clk_ast2700.c
@@ -421,9 +421,9 @@ static int ast2700_soc1_clk_enable(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops ast2700_soc1_clk_ops = {
+static const struct clk_ops_uboot ast2700_soc1_clk_ops = {
 	.get_rate = ast2700_soc1_clk_get_rate,
 	.enable = ast2700_soc1_clk_enable,
 };
 
@@ -881,9 +881,9 @@ static int ast2700_soc0_clk_enable(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops ast2700_soc0_clk_ops = {
+static const struct clk_ops_uboot ast2700_soc0_clk_ops = {
 	.get_rate = ast2700_soc0_clk_get_rate,
 	.enable = ast2700_soc0_clk_enable,
 };
 
diff --git a/drivers/clk/at91/clk-generic.c b/drivers/clk/at91/clk-generic.c
index 3c5cbfa3c970..00b27612096f 100644
--- a/drivers/clk/at91/clk-generic.c
+++ b/drivers/clk/at91/clk-generic.c
@@ -128,9 +128,9 @@ static ulong clk_gck_get_rate(struct clk *clk)
 
 	return parent_rate / (div + 1);
 }
 
-static const struct clk_ops gck_ops = {
+static const struct clk_ops_uboot gck_ops = {
 	.enable = clk_gck_enable,
 	.disable = clk_gck_disable,
 	.set_parent = clk_gck_set_parent,
 	.set_rate = clk_gck_set_rate,
diff --git a/drivers/clk/at91/clk-main.c b/drivers/clk/at91/clk-main.c
index 0542b0667883..5b802cdbdaba 100644
--- a/drivers/clk/at91/clk-main.c
+++ b/drivers/clk/at91/clk-main.c
@@ -96,9 +96,9 @@ static int main_rc_disable(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops main_rc_clk_ops = {
+static const struct clk_ops_uboot main_rc_clk_ops = {
 	.enable = main_rc_enable,
 	.disable = main_rc_disable,
 	.get_rate = clk_generic_get_rate,
 };
@@ -182,9 +182,9 @@ static int clk_main_osc_disable(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops main_osc_clk_ops = {
+static const struct clk_ops_uboot main_osc_clk_ops = {
 	.enable = clk_main_osc_enable,
 	.disable = clk_main_osc_disable,
 	.get_rate = clk_generic_get_rate,
 };
@@ -250,9 +250,9 @@ static int clk_rm9200_main_enable(struct clk *clk)
 
 	return clk_main_probe_frequency(main->reg);
 }
 
-static const struct clk_ops rm9200_main_clk_ops = {
+static const struct clk_ops_uboot rm9200_main_clk_ops = {
 	.enable = clk_rm9200_main_enable,
 };
 
 struct clk *at91_clk_rm9200_main(void __iomem *reg, const char *name,
@@ -337,9 +337,9 @@ static int clk_sam9x5_main_set_parent(struct clk *clk, struct clk *parent)
 
 	return 0;
 }
 
-static const struct clk_ops sam9x5_main_clk_ops = {
+static const struct clk_ops_uboot sam9x5_main_clk_ops = {
 	.enable = clk_sam9x5_main_enable,
 	.set_parent = clk_sam9x5_main_set_parent,
 	.get_rate = clk_generic_get_rate,
 };
diff --git a/drivers/clk/at91/clk-master.c b/drivers/clk/at91/clk-master.c
index 468cce433076..feb7aea13bd8 100644
--- a/drivers/clk/at91/clk-master.c
+++ b/drivers/clk/at91/clk-master.c
@@ -99,9 +99,9 @@ static ulong clk_master_pres_get_rate(struct clk *clk)
 
 	return DIV_ROUND_CLOSEST_ULL(rate, pres);
 }
 
-static const struct clk_ops master_pres_ops = {
+static const struct clk_ops_uboot master_pres_ops = {
 	.enable = clk_master_enable,
 	.get_rate = clk_master_pres_get_rate,
 };
 
@@ -175,9 +175,9 @@ static ulong clk_master_div_get_rate(struct clk *clk)
 
 	return rate;
 }
 
-static const struct clk_ops master_div_ops = {
+static const struct clk_ops_uboot master_div_ops = {
 	.enable = clk_master_enable,
 	.get_rate = clk_master_div_get_rate,
 };
 
@@ -319,9 +319,9 @@ static ulong clk_sama7g5_master_get_rate(struct clk *clk)
 
 	return DIV_ROUND_CLOSEST(parent_rate, div);
 }
 
-static const struct clk_ops sama7g5_master_ops = {
+static const struct clk_ops_uboot sama7g5_master_ops = {
 	.enable = clk_sama7g5_master_enable,
 	.disable = clk_sama7g5_master_disable,
 	.set_rate = clk_sama7g5_master_set_rate,
 	.get_rate = clk_sama7g5_master_get_rate,
diff --git a/drivers/clk/at91/clk-peripheral.c b/drivers/clk/at91/clk-peripheral.c
index c23e1c35bbef..8c74b7015789 100644
--- a/drivers/clk/at91/clk-peripheral.c
+++ b/drivers/clk/at91/clk-peripheral.c
@@ -76,9 +76,9 @@ static int clk_peripheral_disable(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops peripheral_ops = {
+static const struct clk_ops_uboot peripheral_ops = {
 	.enable = clk_peripheral_enable,
 	.disable = clk_peripheral_disable,
 	.get_rate = clk_generic_get_rate,
 };
@@ -203,9 +203,9 @@ static long clk_sam9x5_peripheral_set_rate(struct clk *clk, ulong rate)
 
 	return parent_rate >> shift;
 }
 
-static const struct clk_ops sam9x5_peripheral_ops = {
+static const struct clk_ops_uboot sam9x5_peripheral_ops = {
 	.enable = clk_sam9x5_peripheral_enable,
 	.disable = clk_sam9x5_peripheral_disable,
 	.get_rate = clk_sam9x5_peripheral_get_rate,
 	.set_rate = clk_sam9x5_peripheral_set_rate,
diff --git a/drivers/clk/at91/clk-programmable.c b/drivers/clk/at91/clk-programmable.c
index c67412b98eb0..ce4f63902c7d 100644
--- a/drivers/clk/at91/clk-programmable.c
+++ b/drivers/clk/at91/clk-programmable.c
@@ -119,9 +119,9 @@ static long clk_programmable_set_rate(struct clk *clk, ulong rate)
 
 	return parent_rate >> shift;
 }
 
-static const struct clk_ops programmable_ops = {
+static const struct clk_ops_uboot programmable_ops = {
 	.get_rate = clk_programmable_get_rate,
 	.set_parent = clk_programmable_set_parent,
 	.set_rate = clk_programmable_set_rate,
 };
diff --git a/drivers/clk/at91/clk-sam9x60-pll.c b/drivers/clk/at91/clk-sam9x60-pll.c
index f8af371c8e59..cf56e2c86032 100644
--- a/drivers/clk/at91/clk-sam9x60-pll.c
+++ b/drivers/clk/at91/clk-sam9x60-pll.c
@@ -244,9 +244,9 @@ static int sam9x60_frac_pll_disable(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops sam9x60_frac_pll_ops = {
+static const struct clk_ops_uboot sam9x60_frac_pll_ops = {
 	.enable = sam9x60_frac_pll_enable,
 	.disable = sam9x60_frac_pll_disable,
 	.set_rate = sam9x60_frac_pll_set_rate,
 	.get_rate = sam9x60_frac_pll_get_rate,
@@ -371,16 +371,16 @@ static ulong sam9x60_fixed_div_pll_get_rate(struct clk *clk)
 
 	return parent_rate >> 1;
 }
 
-static const struct clk_ops sam9x60_div_pll_ops = {
+static const struct clk_ops_uboot sam9x60_div_pll_ops = {
 	.enable = sam9x60_div_pll_enable,
 	.disable = sam9x60_div_pll_disable,
 	.set_rate = sam9x60_div_pll_set_rate,
 	.get_rate = sam9x60_div_pll_get_rate,
 };
 
-static const struct clk_ops sam9x60_fixed_div_pll_ops = {
+static const struct clk_ops_uboot sam9x60_fixed_div_pll_ops = {
 	.enable = sam9x60_div_pll_enable,
 	.disable = sam9x60_div_pll_disable,
 	.get_rate = sam9x60_fixed_div_pll_get_rate,
 };
diff --git a/drivers/clk/at91/clk-sam9x60-usb.c b/drivers/clk/at91/clk-sam9x60-usb.c
index 1a7190e6697e..308548519c11 100644
--- a/drivers/clk/at91/clk-sam9x60-usb.c
+++ b/drivers/clk/at91/clk-sam9x60-usb.c
@@ -88,9 +88,9 @@ static long sam9x60_usb_clk_set_rate(struct clk *clk, ulong rate)
 
 	return parent_rate / usbdiv;
 }
 
-static const struct clk_ops sam9x60_usb_ops = {
+static const struct clk_ops_uboot sam9x60_usb_ops = {
 	.set_parent = sam9x60_usb_clk_set_parent,
 	.set_rate = sam9x60_usb_clk_set_rate,
 	.get_rate = sam9x60_usb_clk_get_rate,
 };
diff --git a/drivers/clk/at91/clk-system.c b/drivers/clk/at91/clk-system.c
index 3545b0b24bd7..faa3ddba5d57 100644
--- a/drivers/clk/at91/clk-system.c
+++ b/drivers/clk/at91/clk-system.c
@@ -68,9 +68,9 @@ static int clk_system_disable(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops system_ops = {
+static const struct clk_ops_uboot system_ops = {
 	.enable = clk_system_enable,
 	.disable = clk_system_disable,
 	.get_rate = clk_generic_get_rate,
 };
diff --git a/drivers/clk/at91/clk-utmi.c b/drivers/clk/at91/clk-utmi.c
index 84784ae41ce8..db3d7d69f2cf 100644
--- a/drivers/clk/at91/clk-utmi.c
+++ b/drivers/clk/at91/clk-utmi.c
@@ -112,9 +112,9 @@ static ulong clk_utmi_get_rate(struct clk *clk)
 	/* UTMI clk rate is fixed. */
 	return UTMI_RATE;
 }
 
-static const struct clk_ops utmi_ops = {
+static const struct clk_ops_uboot utmi_ops = {
 	.enable = clk_utmi_enable,
 	.disable = clk_utmi_disable,
 	.get_rate = clk_utmi_get_rate,
 };
@@ -192,9 +192,9 @@ static int clk_utmi_sama7g5_enable(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops sama7g5_utmi_ops = {
+static const struct clk_ops_uboot sama7g5_utmi_ops = {
 	.enable = clk_utmi_sama7g5_enable,
 	.get_rate = clk_utmi_get_rate,
 };
 
diff --git a/drivers/clk/at91/compat.c b/drivers/clk/at91/compat.c
index b921af45f94b..91c6f20f7f49 100644
--- a/drivers/clk/at91/compat.c
+++ b/drivers/clk/at91/compat.c
@@ -152,9 +152,9 @@ static ulong at91_slow_clk_get_rate(struct clk *clk)
 {
 	return CFG_SYS_AT91_SLOW_CLOCK;
 }
 
-static struct clk_ops at91_slow_clk_ops = {
+static struct clk_ops_uboot at91_slow_clk_ops = {
 	.enable = at91_slow_clk_enable,
 	.get_rate = at91_slow_clk_get_rate,
 };
 
@@ -175,9 +175,9 @@ static ulong at91_master_clk_get_rate(struct clk *clk)
 {
 	return gd->arch.mck_rate_hz;
 }
 
-static struct clk_ops at91_master_clk_ops = {
+static struct clk_ops_uboot at91_master_clk_ops = {
 	.get_rate = at91_master_clk_get_rate,
 };
 
 static const struct udevice_id at91_master_clk_match[] = {
@@ -209,9 +209,9 @@ static ulong main_osc_clk_get_rate(struct clk *clk)
 {
 	return gd->arch.main_clk_rate_hz;
 }
 
-static struct clk_ops main_osc_clk_ops = {
+static struct clk_ops_uboot main_osc_clk_ops = {
 	.enable = main_osc_clk_enable,
 	.get_rate = main_osc_clk_get_rate,
 };
 
@@ -250,9 +250,9 @@ static ulong plla_clk_get_rate(struct clk *clk)
 {
 	return gd->arch.plla_rate_hz;
 }
 
-static struct clk_ops plla_clk_ops = {
+static struct clk_ops_uboot plla_clk_ops = {
 	.enable = plla_clk_enable,
 	.get_rate = plla_clk_get_rate,
 };
 
@@ -323,9 +323,9 @@ static long at91_plladiv_clk_set_rate(struct clk *clk, ulong rate)
 
 	return 0;
 }
 
-static struct clk_ops at91_plladiv_clk_ops = {
+static struct clk_ops_uboot at91_plladiv_clk_ops = {
 	.enable = at91_plladiv_clk_enable,
 	.get_rate = at91_plladiv_clk_get_rate,
 	.set_rate = at91_plladiv_clk_set_rate,
 };
@@ -430,9 +430,9 @@ static int system_clk_enable(struct clk *clk)
 
 	return 0;
 }
 
-static struct clk_ops system_clk_ops = {
+static struct clk_ops_uboot system_clk_ops = {
 	.of_xlate = at91_clk_of_xlate,
 	.get_rate = system_clk_get_rate,
 	.set_rate = system_clk_set_rate,
 	.enable = system_clk_enable,
@@ -526,9 +526,9 @@ static ulong periph_get_rate(struct clk *clk)
 
 	return clk_get_rate(&clk_dev);
 }
 
-static struct clk_ops periph_clk_ops = {
+static struct clk_ops_uboot periph_clk_ops = {
 	.of_xlate = at91_clk_of_xlate,
 	.enable = periph_clk_enable,
 	.get_rate = periph_get_rate,
 };
@@ -632,9 +632,9 @@ static ulong utmi_clk_get_rate(struct clk *clk)
 	/* UTMI clk rate is fixed. */
 	return UTMI_RATE;
 }
 
-static struct clk_ops utmi_clk_ops = {
+static struct clk_ops_uboot utmi_clk_ops = {
 	.enable = utmi_clk_enable,
 	.get_rate = utmi_clk_get_rate,
 };
 
@@ -693,9 +693,9 @@ static ulong sama5d4_h32mx_clk_get_rate(struct clk *clk)
 
 	return rate;
 }
 
-static struct clk_ops sama5d4_h32mx_clk_ops = {
+static struct clk_ops_uboot sama5d4_h32mx_clk_ops = {
 	.get_rate = sama5d4_h32mx_clk_get_rate,
 };
 
 static int sama5d4_h32mx_clk_probe(struct udevice *dev)
@@ -841,9 +841,9 @@ static long generic_clk_set_rate(struct clk *clk, ulong rate)
 
 	return 0;
 }
 
-static struct clk_ops generic_clk_ops = {
+static struct clk_ops_uboot generic_clk_ops = {
 	.of_xlate = at91_clk_of_xlate,
 	.get_rate = generic_clk_get_rate,
 	.set_rate = generic_clk_set_rate,
 };
@@ -966,9 +966,9 @@ static long at91_usb_clk_set_rate(struct clk *clk, ulong rate)
 
 	return 0;
 }
 
-static struct clk_ops at91_usb_clk_ops = {
+static struct clk_ops_uboot at91_usb_clk_ops = {
 	.get_rate = at91_usb_clk_get_rate,
 	.set_rate = at91_usb_clk_set_rate,
 };
 
diff --git a/drivers/clk/at91/pmc.c b/drivers/clk/at91/pmc.c
index aa4bc8fa47ad..2a7de0bf6ff1 100644
--- a/drivers/clk/at91/pmc.c
+++ b/drivers/clk/at91/pmc.c
@@ -20,9 +20,9 @@ static int at91_clk_of_xlate(struct clk *clk, struct ofnode_phandle_args *args)
 
 	return 0;
 }
 
-const struct clk_ops at91_clk_ops = {
+const struct clk_ops_uboot at91_clk_ops = {
 	.of_xlate	= at91_clk_of_xlate,
 	.set_rate	= ccf_clk_set_rate,
 	.get_rate	= ccf_clk_get_rate,
 	.enable		= ccf_clk_enable,
diff --git a/drivers/clk/at91/pmc.h b/drivers/clk/at91/pmc.h
index f38868d16655..638c9b769ceb 100644
--- a/drivers/clk/at91/pmc.h
+++ b/drivers/clk/at91/pmc.h
@@ -97,9 +97,9 @@ struct pmc_clk_setup {
 extern const struct clk_programmable_layout at91rm9200_programmable_layout;
 extern const struct clk_programmable_layout at91sam9g45_programmable_layout;
 extern const struct clk_programmable_layout at91sam9x5_programmable_layout;
 
-extern const struct clk_ops at91_clk_ops;
+extern const struct clk_ops_uboot at91_clk_ops;
 
 struct clk *at91_clk_main_rc(void __iomem *reg, const char *name,
 			const char *parent_name);
 struct clk *at91_clk_main_osc(void __iomem *reg, const char *name,
diff --git a/drivers/clk/at91/sckc.c b/drivers/clk/at91/sckc.c
index 410bc0882489..a5b3e1fc6b95 100644
--- a/drivers/clk/at91/sckc.c
+++ b/drivers/clk/at91/sckc.c
@@ -41,9 +41,9 @@ static int sam9x60_sckc_of_xlate(struct clk *clk,
 
 	return 0;
 }
 
-static const struct clk_ops sam9x60_sckc_ops = {
+static const struct clk_ops_uboot sam9x60_sckc_ops = {
 	.of_xlate = sam9x60_sckc_of_xlate,
 	.get_rate = clk_generic_get_rate,
 };
 
@@ -63,9 +63,9 @@ static int sam9x60_td_slck_set_parent(struct clk *clk, struct clk *parent)
 
 	return 0;
 }
 
-static const struct clk_ops sam9x60_td_slck_ops = {
+static const struct clk_ops_uboot sam9x60_td_slck_ops = {
 	.get_rate = clk_generic_get_rate,
 	.set_parent = sam9x60_td_slck_set_parent,
 };
 
diff --git a/drivers/clk/basic/clk_fixed_factor.c b/drivers/clk/basic/clk_fixed_factor.c
index 1d740cf49f62..536639912f1f 100644
--- a/drivers/clk/basic/clk_fixed_factor.c
+++ b/drivers/clk/basic/clk_fixed_factor.c
@@ -35,9 +35,9 @@ static ulong clk_fixed_factor_get_rate(struct clk *clk)
 
 	return rate * ff->mult;
 }
 
-const struct clk_ops clk_fixed_factor_ops = {
+const struct clk_ops_uboot clk_fixed_factor_ops = {
 	.get_rate = clk_fixed_factor_get_rate,
 };
 
 static int clk_fixed_factor_of_to_plat(struct udevice *dev)
diff --git a/drivers/clk/basic/clk_fixed_rate.c b/drivers/clk/basic/clk_fixed_rate.c
index 681bd3db20ed..ee10cdc21613 100644
--- a/drivers/clk/basic/clk_fixed_rate.c
+++ b/drivers/clk/basic/clk_fixed_rate.c
@@ -24,9 +24,9 @@ static int dummy_enable(struct clk *clk)
 {
 	return 0;
 }
 
-const struct clk_ops clk_fixed_rate_ops = {
+const struct clk_ops_uboot clk_fixed_rate_ops = {
 	.get_rate = clk_fixed_rate_get_rate,
 	.enable = dummy_enable,
 	.disable = dummy_enable,
 };
@@ -52,9 +52,9 @@ static ulong clk_fixed_rate_raw_get_rate(struct clk *clk)
 {
 	return container_of(clk, struct clk_fixed_rate, clk)->fixed_rate;
 }
 
-const struct clk_ops clk_fixed_rate_raw_ops = {
+const struct clk_ops_uboot clk_fixed_rate_raw_ops = {
 	.get_rate = clk_fixed_rate_raw_get_rate,
 };
 
 static int clk_fixed_rate_of_to_plat(struct udevice *dev)
diff --git a/drivers/clk/basic/clk_sandbox.c b/drivers/clk/basic/clk_sandbox.c
index 461cf10bc969..24940415d372 100644
--- a/drivers/clk/basic/clk_sandbox.c
+++ b/drivers/clk/basic/clk_sandbox.c
@@ -103,9 +103,9 @@ static int sandbox_clk_request(struct clk *clk)
 	priv->requested[id] = true;
 	return 0;
 }
 
-static struct clk_ops sandbox_clk_ops = {
+static struct clk_ops_uboot sandbox_clk_ops = {
 	.round_rate	= sandbox_clk_round_rate,
 	.get_rate	= sandbox_clk_get_rate,
 	.set_rate	= sandbox_clk_set_rate,
 	.enable		= sandbox_clk_enable,
diff --git a/drivers/clk/clk-cdce9xx.c b/drivers/clk/clk-cdce9xx.c
index 251bb9d4f0be..c4694aa86c28 100644
--- a/drivers/clk/clk-cdce9xx.c
+++ b/drivers/clk/clk-cdce9xx.c
@@ -231,9 +231,9 @@ static const struct udevice_id cdce9xx_clk_of_match[] = {
 	{ .compatible = "ti,cdce949", .data = (u32)&cdce949_chip_info },
 	{ /* sentinel */ },
 };
 
-static const struct clk_ops cdce9xx_clk_ops = {
+static const struct clk_ops_uboot cdce9xx_clk_ops = {
 	.request = cdce9xx_clk_request,
 	.get_rate = cdce9xx_clk_get_rate,
 	.set_rate = cdce9xx_clk_set_rate,
 };
diff --git a/drivers/clk/clk-gpio.c b/drivers/clk/clk-gpio.c
index 4ed143065754..6c2bc91c6a77 100644
--- a/drivers/clk/clk-gpio.c
+++ b/drivers/clk/clk-gpio.c
@@ -41,9 +41,9 @@ static ulong clk_gpio_get_rate(struct clk *clk)
 
 	return clk_get_rate(priv->clk);
 }
 
-const struct clk_ops clk_gpio_ops = {
+const struct clk_ops_uboot clk_gpio_ops = {
 	.enable		= clk_gpio_enable,
 	.disable	= clk_gpio_disable,
 	.get_rate	= clk_gpio_get_rate,
 };
diff --git a/drivers/clk/clk-hsdk-cgu.c b/drivers/clk/clk-hsdk-cgu.c
index 50de12a51c46..200df43e4fe9 100644
--- a/drivers/clk/clk-hsdk-cgu.c
+++ b/drivers/clk/clk-hsdk-cgu.c
@@ -733,9 +733,9 @@ static int hsdk_cgu_disable(struct clk *sclk)
 
 	return -EINVAL;
 }
 
-static const struct clk_ops hsdk_cgu_ops = {
+static const struct clk_ops_uboot hsdk_cgu_ops = {
 	.set_rate = hsdk_cgu_set_rate,
 	.get_rate = hsdk_cgu_get_rate,
 	.disable = hsdk_cgu_disable,
 };
diff --git a/drivers/clk/clk-renesas-pcie.c b/drivers/clk/clk-renesas-pcie.c
index ad57cd4fd288..21ba8da64c59 100644
--- a/drivers/clk/clk-renesas-pcie.c
+++ b/drivers/clk/clk-renesas-pcie.c
@@ -85,9 +85,9 @@ static ulong clk_rs9_get_rate(struct clk *clk)
 
 	return rs9->rate * 4;
 }
 
-static const struct clk_ops clk_rs9_ops = {
+static const struct clk_ops_uboot clk_rs9_ops = {
 	.request = clk_rs9_request,
 	.get_rate = clk_rs9_get_rate,
 };
 
diff --git a/drivers/clk/clk-stub.c b/drivers/clk/clk-stub.c
index 6058f5a207ab..58bcc3fa00b7 100644
--- a/drivers/clk/clk-stub.c
+++ b/drivers/clk/clk-stub.c
@@ -40,9 +40,9 @@ static int stub_clk_nop(struct clk *clk)
 {
 	return 0;
 }
 
-static struct clk_ops stub_clk_ops = {
+static struct clk_ops_uboot stub_clk_ops = {
 	.set_rate = stub_clk_set_rate,
 	.get_rate = stub_clk_get_rate,
 	.enable = stub_clk_nop,
 	.disable = stub_clk_nop,
diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
index 2562beb3f502..56430862c8c7 100644
--- a/drivers/clk/clk-uclass.c
+++ b/drivers/clk/clk-uclass.c
@@ -23,11 +23,11 @@
 #include <linux/bug.h>
 #include <linux/clk-provider.h>
 #include <linux/err.h>
 
-static inline const struct clk_ops *clk_dev_ops(struct udevice *dev)
+static inline const struct clk_ops_uboot *clk_dev_ops(struct udevice *dev)
 {
-	return (const struct clk_ops *)dev->driver->ops;
+	return (const struct clk_ops_uboot *)dev->driver->ops;
 }
 
 struct clk *dev_get_clk_ptr(struct udevice *dev)
 {
@@ -80,9 +80,9 @@ static int clk_get_by_index_tail(int ret, ofnode node,
 				 const char *list_name, int index,
 				 struct clk *clk)
 {
 	struct udevice *dev_clk;
-	const struct clk_ops *ops;
+	const struct clk_ops_uboot *ops;
 
 	assert(clk);
 	clk->dev = NULL;
 	if (ret)
@@ -474,9 +474,9 @@ int clk_release_all(struct clk *clk, unsigned int count)
 }
 
 int clk_request(struct udevice *dev, struct clk *clk)
 {
-	const struct clk_ops *ops;
+	const struct clk_ops_uboot *ops;
 
 	debug("%s(dev=%s, clk=%p)\n", __func__, dev_read_name(dev), clk);
 	if (!clk)
 		return 0;
@@ -491,9 +491,9 @@ int clk_request(struct udevice *dev, struct clk *clk)
 }
 
 ulong clk_get_rate(struct clk *clk)
 {
-	const struct clk_ops *ops;
+	const struct clk_ops_uboot *ops;
 
 	debug("%s(clk=%p)\n", __func__, clk);
 	if (!clk_valid(clk))
 		return 0;
@@ -525,9 +525,9 @@ struct clk *clk_get_parent(struct clk *clk)
 }
 
 long clk_get_parent_rate(struct clk *clk)
 {
-	const struct clk_ops *ops;
+	const struct clk_ops_uboot *ops;
 	struct clk *pclk;
 
 	debug("%s(clk=%p)\n", __func__, clk);
 	if (!clk_valid(clk))
@@ -549,9 +549,9 @@ long clk_get_parent_rate(struct clk *clk)
 }
 
 ulong clk_round_rate(struct clk *clk, ulong rate)
 {
-	const struct clk_ops *ops;
+	const struct clk_ops_uboot *ops;
 
 	debug("%s(clk=%p, rate=%lu)\n", __func__, clk, rate);
 	if (!clk_valid(clk))
 		return 0;
@@ -596,9 +596,9 @@ static void clk_clean_rate_cache(struct clk *clk)
 }
 
 long clk_set_rate(struct clk *clk, ulong rate)
 {
-	const struct clk_ops *ops;
+	const struct clk_ops_uboot *ops;
 	struct clk *clkp;
 
 	debug("%s(clk=%p, rate=%lu)\n", __func__, clk, rate);
 	if (!clk_valid(clk))
@@ -629,9 +629,9 @@ long clk_set_rate(struct clk *clk, ulong rate)
 }
 
 int clk_set_parent(struct clk *clk, struct clk *parent)
 {
-	const struct clk_ops *ops;
+	const struct clk_ops_uboot *ops;
 	int ret;
 
 	debug("%s(clk=%p, parent=%p)\n", __func__, clk, parent);
 	if (!clk_valid(clk))
@@ -667,9 +667,9 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 }
 
 int clk_enable(struct clk *clk)
 {
-	const struct clk_ops *ops;
+	const struct clk_ops_uboot *ops;
 	struct clk *clkp = NULL;
 	int ret;
 
 	debug("%s(clk=%p name=%s)\n", __func__, clk, clk ? clk->dev->name : "NULL");
@@ -728,9 +728,9 @@ int clk_enable_bulk(struct clk_bulk *bulk)
 }
 
 int clk_disable(struct clk *clk)
 {
-	const struct clk_ops *ops;
+	const struct clk_ops_uboot *ops;
 	struct clk *clkp = NULL;
 	int ret;
 
 	debug("%s(clk=%p name=%s)\n", __func__, clk, clk ? clk->dev->name : "NULL");
diff --git a/drivers/clk/clk-xlnx-clock-wizard.c b/drivers/clk/clk-xlnx-clock-wizard.c
index 0ff3d0ec9917..598aac5f3a2a 100644
--- a/drivers/clk/clk-xlnx-clock-wizard.c
+++ b/drivers/clk/clk-xlnx-clock-wizard.c
@@ -104,9 +104,9 @@ static long clk_wzrd_set_rate(struct clk *clk, ulong rate)
 
 	return 0;
 }
 
-static struct clk_ops clk_wzrd_ops = {
+static struct clk_ops_uboot clk_wzrd_ops = {
 	.enable = clk_wzrd_enable,
 	.set_rate = clk_wzrd_set_rate,
 };
 
diff --git a/drivers/clk/clk_bcm6345.c b/drivers/clk/clk_bcm6345.c
index 0b41872b7192..ae72957bbda7 100644
--- a/drivers/clk/clk_bcm6345.c
+++ b/drivers/clk/clk_bcm6345.c
@@ -41,9 +41,9 @@ static int bcm6345_clk_disable(struct clk *clk)
 
 	return 0;
 }
 
-static struct clk_ops bcm6345_clk_ops = {
+static struct clk_ops_uboot bcm6345_clk_ops = {
 	.disable = bcm6345_clk_disable,
 	.enable = bcm6345_clk_enable,
 };
 
diff --git a/drivers/clk/clk_boston.c b/drivers/clk/clk_boston.c
index 71e030f463e1..e7b346ea18e0 100644
--- a/drivers/clk/clk_boston.c
+++ b/drivers/clk/clk_boston.c
@@ -53,9 +53,9 @@ static ulong clk_boston_get_rate(struct clk *clk)
 
 	return (in_rate * mul * 1000000) / div;
 }
 
-const struct clk_ops clk_boston_ops = {
+const struct clk_ops_uboot clk_boston_ops = {
 	.get_rate = clk_boston_get_rate,
 };
 
 static int clk_boston_probe(struct udevice *dev)
diff --git a/drivers/clk/clk_k210.c b/drivers/clk/clk_k210.c
index ba35e8962eb8..f57d26db9a29 100644
--- a/drivers/clk/clk_k210.c
+++ b/drivers/clk/clk_k210.c
@@ -1289,9 +1289,9 @@ static void k210_clk_dump(struct udevice *dev)
 	show_clks(priv, K210_CLK_IN0, 1);
 }
 #endif
 
-static const struct clk_ops k210_clk_ops = {
+static const struct clk_ops_uboot k210_clk_ops = {
 	.request = k210_clk_request,
 	.set_rate = k210_clk_set_rate,
 	.get_rate = k210_clk_get_rate,
 	.set_parent = k210_clk_set_parent,
diff --git a/drivers/clk/clk_octeon.c b/drivers/clk/clk_octeon.c
index fa50265184f0..b2e6221b5bc7 100644
--- a/drivers/clk/clk_octeon.c
+++ b/drivers/clk/clk_octeon.c
@@ -38,9 +38,9 @@ static ulong octeon_clk_get_rate(struct clk *clk)
 
 	return 0;
 }
 
-static struct clk_ops octeon_clk_ops = {
+static struct clk_ops_uboot octeon_clk_ops = {
 	.enable = octeon_clk_enable,
 	.get_rate = octeon_clk_get_rate,
 };
 
diff --git a/drivers/clk/clk_pic32.c b/drivers/clk/clk_pic32.c
index 353a6ae0fcc6..b51921240a1c 100644
--- a/drivers/clk/clk_pic32.c
+++ b/drivers/clk/clk_pic32.c
@@ -417,9 +417,9 @@ static void pic32_dump(struct udevice *dev)
 	}
 }
 #endif
 
-static struct clk_ops pic32_pic32_clk_ops = {
+static struct clk_ops_uboot pic32_pic32_clk_ops = {
 	.set_rate = pic32_set_rate,
 	.get_rate = pic32_get_rate,
 #if IS_ENABLED(CONFIG_CMD_CLK)
 	.dump = pic32_dump,
diff --git a/drivers/clk/clk_scmi.c b/drivers/clk/clk_scmi.c
index 8b42c0636b32..fc368b2efd8d 100644
--- a/drivers/clk/clk_scmi.c
+++ b/drivers/clk/clk_scmi.c
@@ -419,9 +419,9 @@ static int scmi_clk_set_parent(struct clk *clk, struct clk *parent)
 		"%s: SCMI CLOCK: the clock's parent cannot be changed by the agent.\n", __func__);
 	return 0;
 }
 
-static const struct clk_ops scmi_clk_ops = {
+static const struct clk_ops_uboot scmi_clk_ops = {
 	.enable = scmi_clk_enable,
 	.disable = scmi_clk_disable,
 	.get_rate = scmi_clk_get_rate,
 	.set_rate = scmi_clk_set_rate,
diff --git a/drivers/clk/clk_versaclock.c b/drivers/clk/clk_versaclock.c
index 334358c4c459..a6e8ec2e1ac7 100644
--- a/drivers/clk/clk_versaclock.c
+++ b/drivers/clk/clk_versaclock.c
@@ -276,9 +276,9 @@ static int vc5_mux_set_parent(struct clk *hw, unsigned char index)
 
 	return vc5_update_bits(vc5->i2c, VC5_PRIM_SRC_SHDN, mask, src);
 }
 
-static const struct clk_ops vc5_mux_ops = {
+static const struct clk_ops_uboot vc5_mux_ops = {
 	.get_rate	= vc5_mux_get_rate,
 };
 
 static unsigned long vc5_pfd_round_rate(struct clk *hw, unsigned long rate)
@@ -357,9 +357,9 @@ static long vc5_pfd_set_rate(struct clk *hw, unsigned long rate)
 
 	return 0;
 }
 
-static const struct clk_ops vc5_pfd_ops = {
+static const struct clk_ops_uboot vc5_pfd_ops = {
 	.round_rate	= vc5_pfd_round_rate,
 	.get_rate	= vc5_pfd_recalc_rate,
 	.set_rate	= vc5_pfd_set_rate,
 };
@@ -428,9 +428,9 @@ static long vc5_pll_set_rate(struct clk *hw, unsigned long rate)
 
 	return dm_i2c_write(vc5->i2c, VC5_FEEDBACK_INT_DIV, fb, 5);
 }
 
-static const struct clk_ops vc5_pll_ops = {
+static const struct clk_ops_uboot vc5_pll_ops = {
 	.round_rate	= vc5_pll_round_rate,
 	.get_rate	= vc5_pll_recalc_rate,
 	.set_rate	= vc5_pll_set_rate,
 };
@@ -529,9 +529,9 @@ static long vc5_fod_set_rate(struct clk *hw, unsigned long rate)
 
 	return 0;
 }
 
-static const struct clk_ops vc5_fod_ops = {
+static const struct clk_ops_uboot vc5_fod_ops = {
 	.round_rate	= vc5_fod_round_rate,
 	.get_rate	= vc5_fod_recalc_rate,
 	.set_rate	= vc5_fod_set_rate,
 };
@@ -635,22 +635,22 @@ static unsigned long vc5_clk_out_get_rate(struct clk *hw)
 {
 	return clk_get_parent_rate(hw);
 }
 
-static const struct clk_ops vc5_clk_out_ops = {
+static const struct clk_ops_uboot vc5_clk_out_ops = {
 	.enable	= vc5_clk_out_prepare,
 	.disable	= vc5_clk_out_unprepare,
 	.set_rate	= vc5_clk_out_set_rate,
 	.get_rate	= vc5_clk_out_get_rate,
 };
 
-static const struct clk_ops vc5_clk_out_sel_ops = {
+static const struct clk_ops_uboot vc5_clk_out_sel_ops = {
 	.enable	= vc5_clk_out_prepare,
 	.disable	= vc5_clk_out_unprepare,
 	.get_rate	= vc5_clk_out_get_rate,
 };
 
-static const struct clk_ops vc5_clk_ops = {
+static const struct clk_ops_uboot vc5_clk_ops = {
 	.enable	= vc5_clk_out_prepare,
 	.disable	= vc5_clk_out_unprepare,
 	.set_rate	= vc5_clk_out_set_rate,
 	.get_rate	= vc5_clk_out_get_rate,
diff --git a/drivers/clk/clk_versal.c b/drivers/clk/clk_versal.c
index 3de5e63295f8..c2360d4f0d3a 100644
--- a/drivers/clk/clk_versal.c
+++ b/drivers/clk/clk_versal.c
@@ -802,9 +802,9 @@ static int versal_clk_enable(struct clk *clk)
 
 	return 0;
 }
 
-static struct clk_ops versal_clk_ops = {
+static struct clk_ops_uboot versal_clk_ops = {
 	.set_rate = versal_clk_set_rate,
 	.get_rate = versal_clk_get_rate,
 	.enable = versal_clk_enable,
 #if IS_ENABLED(CONFIG_CMD_CLK)
diff --git a/drivers/clk/clk_vexpress_osc.c b/drivers/clk/clk_vexpress_osc.c
index 3d0b9eb16c54..5e129b894f67 100644
--- a/drivers/clk/clk_vexpress_osc.c
+++ b/drivers/clk/clk_vexpress_osc.c
@@ -61,9 +61,9 @@ static long vexpress_osc_clk_set_rate(struct clk *clk, ulong rate)
 	return rate;
 }
 #endif
 
-static struct clk_ops vexpress_osc_clk_ops = {
+static struct clk_ops_uboot vexpress_osc_clk_ops = {
 	.get_rate = vexpress_osc_clk_get_rate,
 #ifndef CONFIG_XPL_BUILD
 	.set_rate = vexpress_osc_clk_set_rate,
 #endif
diff --git a/drivers/clk/clk_zynq.c b/drivers/clk/clk_zynq.c
index cd8bb8740ce7..b675f83f28cb 100644
--- a/drivers/clk/clk_zynq.c
+++ b/drivers/clk/clk_zynq.c
@@ -499,9 +499,9 @@ static void zynq_clk_dump(struct udevice *dev)
 	}
 }
 #endif
 
-static struct clk_ops zynq_clk_ops = {
+static struct clk_ops_uboot zynq_clk_ops = {
 	.get_rate = zynq_clk_get_rate,
 #ifndef CONFIG_XPL_BUILD
 	.set_rate = zynq_clk_set_rate,
 #endif
diff --git a/drivers/clk/clk_zynqmp.c b/drivers/clk/clk_zynqmp.c
index 10977d10a3ba..4904950a61fd 100644
--- a/drivers/clk/clk_zynqmp.c
+++ b/drivers/clk/clk_zynqmp.c
@@ -883,9 +883,9 @@ static int zynqmp_clk_enable(struct clk *clk)
 
 	return ret;
 }
 
-static const struct clk_ops zynqmp_clk_ops = {
+static const struct clk_ops_uboot zynqmp_clk_ops = {
 	.set_rate = zynqmp_clk_set_rate,
 	.get_rate = zynqmp_clk_get_rate,
 	.enable = zynqmp_clk_enable,
 #if IS_ENABLED(CONFIG_CMD_CLK)
diff --git a/drivers/clk/exynos/clk-exynos7420.c b/drivers/clk/exynos/clk-exynos7420.c
index 7de4e688f036..8c8d2ce0d069 100644
--- a/drivers/clk/exynos/clk-exynos7420.c
+++ b/drivers/clk/exynos/clk-exynos7420.c
@@ -103,9 +103,9 @@ static ulong exynos7420_topc_get_rate(struct clk *clk)
 		return 0;
 	}
 }
 
-static struct clk_ops exynos7420_clk_topc_ops = {
+static struct clk_ops_uboot exynos7420_clk_topc_ops = {
 	.get_rate	= exynos7420_topc_get_rate,
 };
 
 static int exynos7420_clk_topc_probe(struct udevice *dev)
@@ -154,9 +154,9 @@ static ulong exynos7420_top0_get_rate(struct clk *clk)
 		return 0;
 	}
 }
 
-static struct clk_ops exynos7420_clk_top0_ops = {
+static struct clk_ops_uboot exynos7420_clk_top0_ops = {
 	.get_rate	= exynos7420_top0_get_rate,
 };
 
 static int exynos7420_clk_top0_probe(struct udevice *dev)
@@ -206,9 +206,9 @@ static ulong exynos7420_peric1_get_rate(struct clk *clk)
 
 	return freq;
 }
 
-static struct clk_ops exynos7420_clk_peric1_ops = {
+static struct clk_ops_uboot exynos7420_clk_peric1_ops = {
 	.get_rate	= exynos7420_peric1_get_rate,
 };
 
 static const struct udevice_id exynos7420_clk_topc_compat[] = {
diff --git a/drivers/clk/exynos/clk-pll.c b/drivers/clk/exynos/clk-pll.c
index 4b67591af109..ec0f4511ebf9 100644
--- a/drivers/clk/exynos/clk-pll.c
+++ b/drivers/clk/exynos/clk-pll.c
@@ -55,9 +55,9 @@ static unsigned long samsung_pll0822x_recalc_rate(struct clk *clk)
 	do_div(fvco, (pdiv << sdiv));
 	return (unsigned long)fvco;
 }
 
-static const struct clk_ops samsung_pll0822x_clk_min_ops = {
+static const struct clk_ops_uboot samsung_pll0822x_clk_min_ops = {
 	.get_rate = samsung_pll0822x_recalc_rate,
 };
 
 /*
@@ -93,9 +93,9 @@ static unsigned long samsung_pll0831x_recalc_rate(struct clk *clk)
 
 	return (unsigned long)fvco;
 }
 
-static const struct clk_ops samsung_pll0831x_clk_min_ops = {
+static const struct clk_ops_uboot samsung_pll0831x_clk_min_ops = {
 	.get_rate = samsung_pll0831x_recalc_rate,
 };
 
 static struct clk *_samsung_clk_register_pll(void __iomem *base,
diff --git a/drivers/clk/exynos/clk.h b/drivers/clk/exynos/clk.h
index c25b7cb59d4f..c8d5d61991ee 100644
--- a/drivers/clk/exynos/clk.h
+++ b/drivers/clk/exynos/clk.h
@@ -32,9 +32,9 @@ static int _name##_of_xlate(struct clk *clk,				\
 									\
 	return 0;							\
 }									\
 									\
-static const struct clk_ops _name##_clk_ops = {				\
+static const struct clk_ops_uboot _name##_clk_ops = {				\
 	.set_rate = ccf_clk_set_rate,					\
 	.get_rate = ccf_clk_get_rate,					\
 	.set_parent = ccf_clk_set_parent,				\
 	.enable = ccf_clk_enable,					\
diff --git a/drivers/clk/ics8n3qv01.c b/drivers/clk/ics8n3qv01.c
index b4064b2b55ad..f0d8b7bcc660 100644
--- a/drivers/clk/ics8n3qv01.c
+++ b/drivers/clk/ics8n3qv01.c
@@ -195,9 +195,9 @@ static int ics8n3qv01_disable(struct clk *clk)
 {
 	return 0;
 }
 
-static const struct clk_ops ics8n3qv01_ops = {
+static const struct clk_ops_uboot ics8n3qv01_ops = {
 	.get_rate = ics8n3qv01_get_rate,
 	.set_rate = ics8n3qv01_set_rate,
 	.enable = ics8n3qv01_enable,
 	.disable = ics8n3qv01_disable,
diff --git a/drivers/clk/imx/clk-composite-8m.c b/drivers/clk/imx/clk-composite-8m.c
index 94c717565ce0..9be815c4872e 100644
--- a/drivers/clk/imx/clk-composite-8m.c
+++ b/drivers/clk/imx/clk-composite-8m.c
@@ -110,9 +110,9 @@ static long imx8m_clk_composite_divider_set_rate(struct clk *clk,
 
 	return clk_get_rate(&composite->clk);
 }
 
-static const struct clk_ops imx8m_clk_composite_divider_ops = {
+static const struct clk_ops_uboot imx8m_clk_composite_divider_ops = {
 	.get_rate = imx8m_clk_composite_divider_recalc_rate,
 	.set_rate = imx8m_clk_composite_divider_set_rate,
 };
 
@@ -173,9 +173,9 @@ static int imx8m_clk_mux_set_parent(struct clk *clk, struct clk *parent)
 
 	return 0;
 }
 
-const struct clk_ops imx8m_clk_mux_ops = {
+const struct clk_ops_uboot imx8m_clk_mux_ops = {
 	.get_rate = clk_generic_get_rate,
 	.set_parent = imx8m_clk_mux_set_parent,
 };
 
diff --git a/drivers/clk/imx/clk-composite-93.c b/drivers/clk/imx/clk-composite-93.c
index 61692d34f926..b591db04c249 100644
--- a/drivers/clk/imx/clk-composite-93.c
+++ b/drivers/clk/imx/clk-composite-93.c
@@ -77,9 +77,9 @@ static int imx93_clk_composite_gate_disable(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops imx93_clk_composite_gate_ops = {
+static const struct clk_ops_uboot imx93_clk_composite_gate_ops = {
 	.enable = imx93_clk_composite_gate_enable,
 	.disable = imx93_clk_composite_gate_disable,
 };
 
diff --git a/drivers/clk/imx/clk-frac-pll.c b/drivers/clk/imx/clk-frac-pll.c
index ddec06fd5f32..207c5c1ed825 100644
--- a/drivers/clk/imx/clk-frac-pll.c
+++ b/drivers/clk/imx/clk-frac-pll.c
@@ -158,9 +158,9 @@ static long clk_pll_set_rate(struct clk *clk, unsigned long rate)
 
 	return clk_pll_recalc_rate(clk);
 }
 
-static const struct clk_ops clk_frac_pll_ops = {
+static const struct clk_ops_uboot clk_frac_pll_ops = {
 	.enable		= clk_pll_prepare,
 	.disable	= clk_pll_unprepare,
 	.set_rate	= clk_pll_set_rate,
 	.get_rate	= clk_pll_recalc_rate,
diff --git a/drivers/clk/imx/clk-fracn-gppll.c b/drivers/clk/imx/clk-fracn-gppll.c
index 14e4b433c237..d0b0f1e0479b 100644
--- a/drivers/clk/imx/clk-fracn-gppll.c
+++ b/drivers/clk/imx/clk-fracn-gppll.c
@@ -324,9 +324,9 @@ static int clk_fracn_gppll_unprepare(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops clk_fracn_gppll_ops = {
+static const struct clk_ops_uboot clk_fracn_gppll_ops = {
 	.enable		= clk_fracn_gppll_prepare,
 	.disable	= clk_fracn_gppll_unprepare,
 	.get_rate	= clk_fracn_gppll_recalc_rate,
 	.set_rate	= clk_fracn_gppll_set_rate,
diff --git a/drivers/clk/imx/clk-gate-93.c b/drivers/clk/imx/clk-gate-93.c
index c27cd3d749e0..b6f905365178 100644
--- a/drivers/clk/imx/clk-gate-93.c
+++ b/drivers/clk/imx/clk-gate-93.c
@@ -102,9 +102,9 @@ static long imx93_clk_set_rate(struct clk *clk, ulong rate)
 
 	return -ENODEV;
 }
 
-static const struct clk_ops imx93_clk_gate_ops = {
+static const struct clk_ops_uboot imx93_clk_gate_ops = {
 	.enable = imx93_clk_gate_enable,
 	.disable = imx93_clk_gate_disable,
 	.get_rate = clk_generic_get_rate,
 	.set_rate = imx93_clk_set_rate,
diff --git a/drivers/clk/imx/clk-gate2.c b/drivers/clk/imx/clk-gate2.c
index 04decc6d4958..d570915d3b64 100644
--- a/drivers/clk/imx/clk-gate2.c
+++ b/drivers/clk/imx/clk-gate2.c
@@ -82,9 +82,9 @@ static long clk_gate2_set_rate(struct clk *clk, ulong rate)
 
 	return -ENODEV;
 }
 
-static const struct clk_ops clk_gate2_ops = {
+static const struct clk_ops_uboot clk_gate2_ops = {
 	.set_rate = clk_gate2_set_rate,
 	.enable = clk_gate2_enable,
 	.disable = clk_gate2_disable,
 	.get_rate = clk_generic_get_rate,
diff --git a/drivers/clk/imx/clk-imx6q.c b/drivers/clk/imx/clk-imx6q.c
index 846b8011f5c5..8d0888c13fb6 100644
--- a/drivers/clk/imx/clk-imx6q.c
+++ b/drivers/clk/imx/clk-imx6q.c
@@ -38,9 +38,9 @@ static int imx6q_clk_request(struct clk *clk)
 
 	return 0;
 }
 
-static struct clk_ops imx6q_clk_ops = {
+static struct clk_ops_uboot imx6q_clk_ops = {
 	.request = imx6q_clk_request,
 	.set_rate = ccf_clk_set_rate,
 	.get_rate = ccf_clk_get_rate,
 	.enable = ccf_clk_enable,
diff --git a/drivers/clk/imx/clk-imx6ul.c b/drivers/clk/imx/clk-imx6ul.c
index 32fb949ffbcc..541e63e8717b 100644
--- a/drivers/clk/imx/clk-imx6ul.c
+++ b/drivers/clk/imx/clk-imx6ul.c
@@ -24,9 +24,9 @@ static int imx6ul_clk_request(struct clk *clk)
 
 	return 0;
 }
 
-static struct clk_ops imx6ul_clk_ops = {
+static struct clk_ops_uboot imx6ul_clk_ops = {
 	.request = imx6ul_clk_request,
 	.set_rate = ccf_clk_set_rate,
 	.get_rate = ccf_clk_get_rate,
 	.enable = ccf_clk_enable,
diff --git a/drivers/clk/imx/clk-imx8.c b/drivers/clk/imx/clk-imx8.c
index d3eea4738255..101f66c16a4e 100644
--- a/drivers/clk/imx/clk-imx8.c
+++ b/drivers/clk/imx/clk-imx8.c
@@ -77,9 +77,9 @@ static void imx8_clk_dump(struct udevice *dev)
 	}
 }
 #endif
 
-static struct clk_ops imx8_clk_ops = {
+static struct clk_ops_uboot imx8_clk_ops = {
 	.set_rate = imx8_clk_set_rate,
 	.get_rate = imx8_clk_get_rate,
 	.enable = imx8_clk_enable,
 	.disable = imx8_clk_disable,
diff --git a/drivers/clk/imx/clk-imxrt1020.c b/drivers/clk/imx/clk-imxrt1020.c
index c14afdaf2364..c2797237a002 100644
--- a/drivers/clk/imx/clk-imxrt1020.c
+++ b/drivers/clk/imx/clk-imxrt1020.c
@@ -12,9 +12,9 @@
 #include <dt-bindings/clock/imxrt1020-clock.h>
 
 #include "clk.h"
 
-static struct clk_ops imxrt1020_clk_ops = {
+static struct clk_ops_uboot imxrt1020_clk_ops = {
 	.set_rate = ccf_clk_set_rate,
 	.get_rate = ccf_clk_get_rate,
 	.enable = ccf_clk_enable,
 	.disable = ccf_clk_disable,
diff --git a/drivers/clk/imx/clk-imxrt1170.c b/drivers/clk/imx/clk-imxrt1170.c
index a35de8963c46..289d23dc0b81 100644
--- a/drivers/clk/imx/clk-imxrt1170.c
+++ b/drivers/clk/imx/clk-imxrt1170.c
@@ -88,9 +88,9 @@ static int imxrt1170_clk_set_parent(struct clk *clk, struct clk *parent)
 
 	return clk_set_parent(c, cp);
 }
 
-static struct clk_ops imxrt1170_clk_ops = {
+static struct clk_ops_uboot imxrt1170_clk_ops = {
 	.set_rate = imxrt1170_clk_set_rate,
 	.get_rate = imxrt1170_clk_get_rate,
 	.enable = imxrt1170_clk_enable,
 	.disable = imxrt1170_clk_disable,
diff --git a/drivers/clk/imx/clk-pfd.c b/drivers/clk/imx/clk-pfd.c
index 8d98cd58898b..58702034ab51 100644
--- a/drivers/clk/imx/clk-pfd.c
+++ b/drivers/clk/imx/clk-pfd.c
@@ -73,9 +73,9 @@ static long clk_pfd_set_rate(struct clk *clk, unsigned long rate)
 
 	return 0;
 }
 
-static const struct clk_ops clk_pfd_ops = {
+static const struct clk_ops_uboot clk_pfd_ops = {
 	.get_rate	= clk_pfd_recalc_rate,
 	.set_rate	= clk_pfd_set_rate,
 };
 
diff --git a/drivers/clk/imx/clk-pll14xx.c b/drivers/clk/imx/clk-pll14xx.c
index 5005de844dbc..dacd5851f292 100644
--- a/drivers/clk/imx/clk-pll14xx.c
+++ b/drivers/clk/imx/clk-pll14xx.c
@@ -371,16 +371,16 @@ static int clk_pll14xx_unprepare(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops clk_pll1416x_ops = {
+static const struct clk_ops_uboot clk_pll1416x_ops = {
 	.enable		= clk_pll14xx_prepare,
 	.disable	= clk_pll14xx_unprepare,
 	.set_rate	= clk_pll1416x_set_rate,
 	.get_rate	= clk_pll1416x_recalc_rate,
 };
 
-static const struct clk_ops clk_pll1443x_ops = {
+static const struct clk_ops_uboot clk_pll1443x_ops = {
 	.enable		= clk_pll14xx_prepare,
 	.disable	= clk_pll14xx_unprepare,
 	.set_rate	= clk_pll1443x_set_rate,
 	.get_rate	= clk_pll1443x_recalc_rate,
diff --git a/drivers/clk/imx/clk-pllv3.c b/drivers/clk/imx/clk-pllv3.c
index 0d2ec0c2ada2..2527ade99c88 100644
--- a/drivers/clk/imx/clk-pllv3.c
+++ b/drivers/clk/imx/clk-pllv3.c
@@ -139,16 +139,16 @@ static int clk_pllv3_generic_disable(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops clk_pllv3_generic_ops = {
+static const struct clk_ops_uboot clk_pllv3_generic_ops = {
 	.get_rate	= clk_pllv3_generic_get_rate,
 	.enable		= clk_pllv3_generic_enable,
 	.disable	= clk_pllv3_generic_disable,
 	.set_rate	= clk_pllv3_generic_set_rate,
 };
 
-static const struct clk_ops clk_pllv3_genericv2_ops = {
+static const struct clk_ops_uboot clk_pllv3_genericv2_ops = {
 	.get_rate	= clk_pllv3_genericv2_get_rate,
 	.enable		= clk_pllv3_generic_enable,
 	.disable	= clk_pllv3_generic_disable,
 	.set_rate	= clk_pllv3_genericv2_set_rate,
@@ -192,9 +192,9 @@ static long clk_pllv3_sys_set_rate(struct clk *clk, ulong rate)
 
 	return 0;
 }
 
-static const struct clk_ops clk_pllv3_sys_ops = {
+static const struct clk_ops_uboot clk_pllv3_sys_ops = {
 	.enable		= clk_pllv3_generic_enable,
 	.disable	= clk_pllv3_generic_disable,
 	.get_rate	= clk_pllv3_sys_get_rate,
 	.set_rate	= clk_pllv3_sys_set_rate,
@@ -260,9 +260,9 @@ static long clk_pllv3_av_set_rate(struct clk *clk, ulong rate)
 
 	return 0;
 }
 
-static const struct clk_ops clk_pllv3_av_ops = {
+static const struct clk_ops_uboot clk_pllv3_av_ops = {
 	.enable		= clk_pllv3_generic_enable,
 	.disable	= clk_pllv3_generic_disable,
 	.get_rate	= clk_pllv3_av_get_rate,
 	.set_rate	= clk_pllv3_av_set_rate,
@@ -274,9 +274,9 @@ static ulong clk_pllv3_enet_get_rate(struct clk *clk)
 
 	return pll->ref_clock;
 }
 
-static const struct clk_ops clk_pllv3_enet_ops = {
+static const struct clk_ops_uboot clk_pllv3_enet_ops = {
 	.enable	= clk_pllv3_generic_enable,
 	.disable	= clk_pllv3_generic_disable,
 	.get_rate	= clk_pllv3_enet_get_rate,
 };
diff --git a/drivers/clk/intel/clk_intel.c b/drivers/clk/intel/clk_intel.c
index a677a7caac7c..1d473ebb4d90 100644
--- a/drivers/clk/intel/clk_intel.c
+++ b/drivers/clk/intel/clk_intel.c
@@ -18,9 +18,9 @@ static ulong intel_clk_get_rate(struct clk *clk)
 		return -ENODEV;
 	}
 }
 
-static struct clk_ops intel_clk_ops = {
+static struct clk_ops_uboot intel_clk_ops = {
 	.get_rate	= intel_clk_get_rate,
 };
 
 static const struct udevice_id intel_clk_ids[] = {
diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 068814178131..1ce450d6ba52 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -277,9 +277,9 @@ static int mtk_clk_lookup_parent(struct clk *clk, int parent, u16 flags,
 	memset(out, 0, sizeof(*out));
 	out->dev = pdev ?: clk->dev;
 	args.node = dev_ofnode(out->dev);
 
-	return ((struct clk_ops *)out->dev->driver->ops)->of_xlate(out, &args);
+	return ((struct clk_ops_uboot *)out->dev->driver->ops)->of_xlate(out, &args);
 }
 
 static ulong mtk_find_parent_rate(struct mtk_clk_priv *priv, struct clk *clk,
 				  const int parent, u16 flags)
@@ -1024,9 +1024,9 @@ static void mtk_clk_dump(struct udevice *dev)
 	}
 }
 #endif
 
-const struct clk_ops mtk_clk_ops = {
+const struct clk_ops_uboot mtk_clk_ops = {
 	.of_xlate = mtk_clk_of_xlate,
 	.enable = mtk_clk_enable,
 	.disable = mtk_clk_disable,
 	.set_rate = mtk_clk_set_rate,
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 0ad65357826c..9ac98899c6a2 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -305,9 +305,9 @@ struct mtk_clk_priv {
 	void __iomem *base;
 	const struct mtk_clk_tree *tree;
 };
 
-extern const struct clk_ops mtk_clk_ops;
+extern const struct clk_ops_uboot mtk_clk_ops;
 
 int mtk_clk_probe(struct udevice *dev);
 
 #endif /* __DRV_CLK_MTK_H */
diff --git a/drivers/clk/meson/a1.c b/drivers/clk/meson/a1.c
index 9796f9d336aa..ecdfec31b08f 100644
--- a/drivers/clk/meson/a1.c
+++ b/drivers/clk/meson/a1.c
@@ -223,9 +223,9 @@ static const struct udevice_id meson_clk_ids[] = {
 	},
 	{ }
 };
 
-static struct clk_ops meson_clk_ops = {
+static struct clk_ops_uboot meson_clk_ops = {
 	.disable	= meson_clk_disable,
 	.enable		= meson_clk_enable,
 	.get_rate	= meson_clk_get_rate,
 	.set_rate	= meson_clk_set_rate,
diff --git a/drivers/clk/meson/axg-ao.c b/drivers/clk/meson/axg-ao.c
index 5f897d89e9bf..cb86acaf9a21 100644
--- a/drivers/clk/meson/axg-ao.c
+++ b/drivers/clk/meson/axg-ao.c
@@ -59,9 +59,9 @@ static int meson_clk_request(struct clk *clk)
 
 	return 0;
 }
 
-static struct clk_ops meson_clk_ops = {
+static struct clk_ops_uboot meson_clk_ops = {
 	.disable	= meson_axg_ao_clk_disable,
 	.enable		= meson_axg_ao_clk_enable,
 	.request	= meson_clk_request,
 };
diff --git a/drivers/clk/meson/axg.c b/drivers/clk/meson/axg.c
index 3b5f4af9f4c5..01ba535cdf47 100644
--- a/drivers/clk/meson/axg.c
+++ b/drivers/clk/meson/axg.c
@@ -299,9 +299,9 @@ static int meson_clk_probe(struct udevice *dev)
 
 	return 0;
 }
 
-static struct clk_ops meson_clk_ops = {
+static struct clk_ops_uboot meson_clk_ops = {
 	.disable	= meson_axg_clk_disable,
 	.enable		= meson_axg_clk_enable,
 	.get_rate	= meson_axg_clk_get_rate,
 };
diff --git a/drivers/clk/meson/clk-measure.c b/drivers/clk/meson/clk-measure.c
index f653fc635527..a89721638bcb 100644
--- a/drivers/clk/meson/clk-measure.c
+++ b/drivers/clk/meson/clk-measure.c
@@ -590,9 +590,9 @@ static int meson_clk_msr_probe(struct udevice *dev)
 
 	return 0;
 }
 
-static struct clk_ops meson_clk_msr_ops = {
+static struct clk_ops_uboot meson_clk_msr_ops = {
 	.of_xlate = meson_clk_msr_xlate,
 	.dump = meson_clk_msr_dump,
 };
 
diff --git a/drivers/clk/meson/g12a-ao.c b/drivers/clk/meson/g12a-ao.c
index d9425f900f32..4e49fafd3f6e 100644
--- a/drivers/clk/meson/g12a-ao.c
+++ b/drivers/clk/meson/g12a-ao.c
@@ -59,9 +59,9 @@ static int meson_clk_request(struct clk *clk)
 
 	return 0;
 }
 
-static struct clk_ops meson_clk_ops = {
+static struct clk_ops_uboot meson_clk_ops = {
 	.disable	= meson_g12a_ao_clk_disable,
 	.enable		= meson_g12a_ao_clk_enable,
 	.request	= meson_clk_request,
 };
diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index c862cb1b8925..81e7fbc58f1b 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -994,9 +994,9 @@ static int meson_clk_probe(struct udevice *dev)
 
 	return 0;
 }
 
-static struct clk_ops meson_clk_ops = {
+static struct clk_ops_uboot meson_clk_ops = {
 	.disable	= meson_g12a_clk_disable,
 	.enable		= meson_g12a_clk_enable,
 	.get_rate	= meson_g12a_clk_get_rate,
 	.set_parent	= meson_g12a_clk_set_parent,
diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 1d84130dd0a7..44d2d3bfaff1 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -948,9 +948,9 @@ static int meson_clk_probe(struct udevice *dev)
 
 	return 0;
 }
 
-static struct clk_ops meson_clk_ops = {
+static struct clk_ops_uboot meson_clk_ops = {
 	.disable	= meson_gxbb_clk_disable,
 	.enable		= meson_gxbb_clk_enable,
 	.get_rate	= meson_gxbb_clk_get_rate,
 	.set_parent	= meson_gxbb_clk_set_parent,
diff --git a/drivers/clk/meson/s4.c b/drivers/clk/meson/s4.c
index 446c9b168f1a..498b89998d02 100644
--- a/drivers/clk/meson/s4.c
+++ b/drivers/clk/meson/s4.c
@@ -579,9 +579,9 @@ static const struct udevice_id meson_clk_ids[] = {
 	},
 	{ }
 };
 
-static struct clk_ops meson_clk_ops = {
+static struct clk_ops_uboot meson_clk_ops = {
 	.disable	= meson_clk_disable,
 	.enable		= meson_clk_enable,
 	.get_rate	= meson_clk_get_rate,
 	.set_rate	= meson_clk_set_rate,
diff --git a/drivers/clk/microchip/mpfs_clk_cfg.c b/drivers/clk/microchip/mpfs_clk_cfg.c
index eb3806dc0609..d24017b5cc11 100644
--- a/drivers/clk/microchip/mpfs_clk_cfg.c
+++ b/drivers/clk/microchip/mpfs_clk_cfg.c
@@ -137,9 +137,9 @@ int mpfs_clk_register_cfgs(struct clk *parent, struct regmap *regmap)
 	}
 	return 0;
 }
 
-const struct clk_ops mpfs_cfg_clk_ops = {
+const struct clk_ops_uboot mpfs_cfg_clk_ops = {
 	.set_rate = mpfs_cfg_clk_set_rate,
 	.get_rate = mpfs_cfg_clk_recalc_rate,
 };
 
diff --git a/drivers/clk/microchip/mpfs_clk_msspll.c b/drivers/clk/microchip/mpfs_clk_msspll.c
index 02b4a3444671..489f6cc67d4b 100644
--- a/drivers/clk/microchip/mpfs_clk_msspll.c
+++ b/drivers/clk/microchip/mpfs_clk_msspll.c
@@ -105,9 +105,9 @@ int mpfs_clk_register_msspll(void __iomem *base, struct clk *parent)
 
 	return 0;
 }
 
-const struct clk_ops mpfs_msspll_clk_ops = {
+const struct clk_ops_uboot mpfs_msspll_clk_ops = {
 	.get_rate = mpfs_clk_msspll_recalc_rate,
 };
 
 U_BOOT_DRIVER(mpfs_msspll_clock) = {
diff --git a/drivers/clk/microchip/mpfs_clk_periph.c b/drivers/clk/microchip/mpfs_clk_periph.c
index 706d6841ee49..ecdfa9c36359 100644
--- a/drivers/clk/microchip/mpfs_clk_periph.c
+++ b/drivers/clk/microchip/mpfs_clk_periph.c
@@ -183,9 +183,9 @@ int mpfs_clk_register_periphs(struct udevice *dev, struct regmap *regmap)
 
 	return 0;
 }
 
-const struct clk_ops mpfs_periph_clk_ops = {
+const struct clk_ops_uboot mpfs_periph_clk_ops = {
 	.enable = mpfs_periph_clk_enable,
 	.disable = mpfs_periph_clk_disable,
 	.get_rate = mpfs_periph_clk_recalc_rate,
 };
diff --git a/drivers/clk/mpc83xx_clk.c b/drivers/clk/mpc83xx_clk.c
index a43fff2e7ed9..e163959a7b75 100644
--- a/drivers/clk/mpc83xx_clk.c
+++ b/drivers/clk/mpc83xx_clk.c
@@ -311,9 +311,9 @@ int get_serial_clock(void)
 
 	return priv->speed[MPC83XX_CLK_CSB];
 }
 
-const struct clk_ops mpc83xx_clk_ops = {
+const struct clk_ops_uboot mpc83xx_clk_ops = {
 	.request = mpc83xx_clk_request,
 	.get_rate = mpc83xx_clk_get_rate,
 	.enable = mpc83xx_clk_enable,
 };
diff --git a/drivers/clk/mtmips/clk-mt7620.c b/drivers/clk/mtmips/clk-mt7620.c
index 57d2e2f04c64..812e7bb5a570 100644
--- a/drivers/clk/mtmips/clk-mt7620.c
+++ b/drivers/clk/mtmips/clk-mt7620.c
@@ -104,9 +104,9 @@ static int mt7620_clk_disable(struct clk *clk)
 
 	return mt7620_clkcfg1_rmw(priv, BIT(clk->id), 0);
 }
 
-const struct clk_ops mt7620_clk_ops = {
+const struct clk_ops_uboot mt7620_clk_ops = {
 	.enable = mt7620_clk_enable,
 	.disable = mt7620_clk_disable,
 	.get_rate = mt7620_clk_get_rate,
 };
diff --git a/drivers/clk/mtmips/clk-mt7621.c b/drivers/clk/mtmips/clk-mt7621.c
index 03363b70d74e..6e780b7c9c45 100644
--- a/drivers/clk/mtmips/clk-mt7621.c
+++ b/drivers/clk/mtmips/clk-mt7621.c
@@ -180,9 +180,9 @@ static int mt7621_clk_request(struct clk *clk)
 		return -EINVAL;
 	return 0;
 }
 
-const struct clk_ops mt7621_clk_ops = {
+const struct clk_ops_uboot mt7621_clk_ops = {
 	.request = mt7621_clk_request,
 	.enable = mt7621_clk_enable,
 	.disable = mt7621_clk_disable,
 	.get_rate = mt7621_clk_get_rate,
diff --git a/drivers/clk/mtmips/clk-mt7628.c b/drivers/clk/mtmips/clk-mt7628.c
index 2e263fb2cd28..a8cb5f7ae100 100644
--- a/drivers/clk/mtmips/clk-mt7628.c
+++ b/drivers/clk/mtmips/clk-mt7628.c
@@ -100,9 +100,9 @@ static int mt7628_clk_disable(struct clk *clk)
 
 	return 0;
 }
 
-const struct clk_ops mt7628_clk_ops = {
+const struct clk_ops_uboot mt7628_clk_ops = {
 	.enable = mt7628_clk_enable,
 	.disable = mt7628_clk_disable,
 	.get_rate = mt7628_clk_get_rate,
 };
diff --git a/drivers/clk/mvebu/armada-37xx-periph.c b/drivers/clk/mvebu/armada-37xx-periph.c
index c6526f67b6b5..988067afa3e0 100644
--- a/drivers/clk/mvebu/armada-37xx-periph.c
+++ b/drivers/clk/mvebu/armada-37xx-periph.c
@@ -598,9 +598,9 @@ static int armada_37xx_periph_clk_probe(struct udevice *dev)
 
 	return 0;
 }
 
-static const struct clk_ops armada_37xx_periph_clk_ops = {
+static const struct clk_ops_uboot armada_37xx_periph_clk_ops = {
 	.get_rate = armada_37xx_periph_clk_get_rate,
 	.set_rate = armada_37xx_periph_clk_set_rate,
 	.set_parent = armada_37xx_periph_clk_set_parent,
 	.enable = armada_37xx_periph_clk_enable,
diff --git a/drivers/clk/mvebu/armada-37xx-tbg.c b/drivers/clk/mvebu/armada-37xx-tbg.c
index c1bab84c070e..598604f10c47 100644
--- a/drivers/clk/mvebu/armada-37xx-tbg.c
+++ b/drivers/clk/mvebu/armada-37xx-tbg.c
@@ -134,9 +134,9 @@ static int armada_37xx_tbg_clk_probe(struct udevice *dev)
 
 	return 0;
 }
 
-static const struct clk_ops armada_37xx_tbg_clk_ops = {
+static const struct clk_ops_uboot armada_37xx_tbg_clk_ops = {
 	.get_rate = armada_37xx_tbg_clk_get_rate,
 };
 
 static const struct udevice_id armada_37xx_tbg_clk_ids[] = {
diff --git a/drivers/clk/nuvoton/clk_npcm.c b/drivers/clk/nuvoton/clk_npcm.c
index 2866508394a7..b609e6236cb7 100644
--- a/drivers/clk/nuvoton/clk_npcm.c
+++ b/drivers/clk/nuvoton/clk_npcm.c
@@ -299,9 +299,9 @@ static int npcm_clk_request(struct clk *clk)
 
 	return 0;
 }
 
-const struct clk_ops npcm_clk_ops = {
+const struct clk_ops_uboot npcm_clk_ops = {
 	.get_rate = npcm_clk_get_rate,
 	.set_rate = npcm_clk_set_rate,
 	.set_parent = npcm_clk_set_parent,
 	.request = npcm_clk_request,
diff --git a/drivers/clk/nuvoton/clk_npcm.h b/drivers/clk/nuvoton/clk_npcm.h
index b4726d8381ea..0e5b1ba8b432 100644
--- a/drivers/clk/nuvoton/clk_npcm.h
+++ b/drivers/clk/nuvoton/clk_npcm.h
@@ -100,7 +100,7 @@ struct npcm_clk_priv {
 	struct npcm_clk_data *clk_data;
 	int num_clks;
 };
 
-extern const struct clk_ops npcm_clk_ops;
+extern const struct clk_ops_uboot npcm_clk_ops;
 
 #endif
diff --git a/drivers/clk/owl/clk_owl.c b/drivers/clk/owl/clk_owl.c
index ac96e979fe43..e0df60ca64e6 100644
--- a/drivers/clk/owl/clk_owl.c
+++ b/drivers/clk/owl/clk_owl.c
@@ -237,9 +237,9 @@ static int owl_clk_probe(struct udevice *dev)
 
 	return 0;
 }
 
-static const struct clk_ops owl_clk_ops = {
+static const struct clk_ops_uboot owl_clk_ops = {
 	.enable = owl_clk_enable,
 	.disable = owl_clk_disable,
 	.get_rate = owl_clk_get_rate,
 	.set_rate = owl_clk_set_rate,
diff --git a/drivers/clk/qcom/clock-milos.c b/drivers/clk/qcom/clock-milos.c
index cddc08e4199d..5d6bbd97e9e6 100644
--- a/drivers/clk/qcom/clock-milos.c
+++ b/drivers/clk/qcom/clock-milos.c
@@ -182,9 +182,9 @@ static int milos_rpmh_clk_nop(struct clk *clk)
 {
 	return 0;
 }
 
-static struct clk_ops milos_rpmh_clk_ops = {
+static struct clk_ops_uboot milos_rpmh_clk_ops = {
 	.set_rate = milos_rpmh_clk_set_rate,
 	.get_rate = milos_rpmh_clk_get_rate,
 	.enable = milos_rpmh_clk_nop,
 	.disable = milos_rpmh_clk_nop,
@@ -244,9 +244,9 @@ static int tcsrcc_milos_clk_probe(struct udevice *dev)
 
 	return 0;
 }
 
-static struct clk_ops tcsrcc_milos_clk_ops = {
+static struct clk_ops_uboot tcsrcc_milos_clk_ops = {
 	.enable = tcsrcc_milos_clk_enable,
 	.get_rate = tcsrcc_milos_clk_get_rate,
 };
 
diff --git a/drivers/clk/qcom/clock-qcom.c b/drivers/clk/qcom/clock-qcom.c
index b2ae0991eebf..1b8d08e238b4 100644
--- a/drivers/clk/qcom/clock-qcom.c
+++ b/drivers/clk/qcom/clock-qcom.c
@@ -376,9 +376,9 @@ static void __maybe_unused msm_dump_clks(struct udevice *dev)
 	dump_gplls(dev, priv->base);
 	dump_rcgs(dev);
 }
 
-static struct clk_ops msm_clk_ops = {
+static struct clk_ops_uboot msm_clk_ops = {
 	.set_rate = msm_clk_set_rate,
 	.enable = msm_clk_enable,
 #if IS_ENABLED(CONFIG_CMD_CLK)
 	.dump = msm_dump_clks,
diff --git a/drivers/clk/qcom/clock-rpmh.c b/drivers/clk/qcom/clock-rpmh.c
index f404486d02aa..70b916168df7 100644
--- a/drivers/clk/qcom/clock-rpmh.c
+++ b/drivers/clk/qcom/clock-rpmh.c
@@ -37,9 +37,9 @@ static int qcom_rpmh_clk_nop(struct clk *clk)
 {
 	return 0;
 }
 
-static struct clk_ops qcom_rpmh_clk_ops = {
+static struct clk_ops_uboot qcom_rpmh_clk_ops = {
 	.set_rate = qcom_rpmh_clk_set_rate,
 	.get_rate = qcom_rpmh_clk_get_rate,
 	.enable = qcom_rpmh_clk_nop,
 	.disable = qcom_rpmh_clk_nop,
diff --git a/drivers/clk/qcom/clock-sm8550.c b/drivers/clk/qcom/clock-sm8550.c
index daf89b565372..5e00b50213ee 100644
--- a/drivers/clk/qcom/clock-sm8550.c
+++ b/drivers/clk/qcom/clock-sm8550.c
@@ -344,9 +344,9 @@ static int tcsrcc_sm8550_clk_probe(struct udevice *dev)
 
 	return 0;
 }
 
-static struct clk_ops tcsrcc_sm8550_clk_ops = {
+static struct clk_ops_uboot tcsrcc_sm8550_clk_ops = {
 	.enable = tcsrcc_sm8550_clk_enable,
 	.get_rate = tcsrcc_sm8550_clk_get_rate,
 };
 
diff --git a/drivers/clk/qcom/clock-sm8650.c b/drivers/clk/qcom/clock-sm8650.c
index 340ebbbcb97c..2dd9902b6fa8 100644
--- a/drivers/clk/qcom/clock-sm8650.c
+++ b/drivers/clk/qcom/clock-sm8650.c
@@ -342,9 +342,9 @@ static int tcsrcc_sm8650_clk_probe(struct udevice *dev)
 
 	return 0;
 }
 
-static struct clk_ops tcsrcc_sm8650_clk_ops = {
+static struct clk_ops_uboot tcsrcc_sm8650_clk_ops = {
 	.enable = tcsrcc_sm8650_clk_enable,
 	.get_rate = tcsrcc_sm8650_clk_get_rate,
 };
 
diff --git a/drivers/clk/qcom/clock-x1e80100.c b/drivers/clk/qcom/clock-x1e80100.c
index 0500d3570dcf..8c2fcaecc44b 100644
--- a/drivers/clk/qcom/clock-x1e80100.c
+++ b/drivers/clk/qcom/clock-x1e80100.c
@@ -375,9 +375,9 @@ static int tcsrcc_x1e80100_clk_probe(struct udevice *dev)
 
 	return 0;
 }
 
-static struct clk_ops tcsrcc_x1e80100_clk_ops = {
+static struct clk_ops_uboot tcsrcc_x1e80100_clk_ops = {
 	.enable = tcsrcc_x1e80100_clk_enable,
 	.get_rate = tcsrcc_x1e80100_clk_get_rate,
 };
 
diff --git a/drivers/clk/renesas/clk-rcar-gen2.c b/drivers/clk/renesas/clk-rcar-gen2.c
index 11c473d6455e..435ea3f5f37e 100644
--- a/drivers/clk/renesas/clk-rcar-gen2.c
+++ b/drivers/clk/renesas/clk-rcar-gen2.c
@@ -259,9 +259,9 @@ static int gen2_clk_of_xlate(struct clk *clk, struct ofnode_phandle_args *args)
 
 	return 0;
 }
 
-const struct clk_ops gen2_clk_ops = {
+const struct clk_ops_uboot gen2_clk_ops = {
 	.enable		= gen2_clk_enable,
 	.disable	= gen2_clk_disable,
 	.get_rate	= gen2_clk_get_rate,
 	.set_rate	= gen2_clk_set_rate,
diff --git a/drivers/clk/renesas/clk-rcar-gen3.c b/drivers/clk/renesas/clk-rcar-gen3.c
index 08916a56ba99..4fe22b27c284 100644
--- a/drivers/clk/renesas/clk-rcar-gen3.c
+++ b/drivers/clk/renesas/clk-rcar-gen3.c
@@ -451,9 +451,9 @@ static int gen3_clk_of_xlate(struct clk *clk, struct ofnode_phandle_args *args)
 
 	return 0;
 }
 
-const struct clk_ops gen3_clk_ops = {
+const struct clk_ops_uboot gen3_clk_ops = {
 	.enable		= gen3_clk_enable,
 	.disable	= gen3_clk_disable,
 	.get_rate	= gen3_clk_get_rate,
 	.set_rate	= gen3_clk_set_rate,
diff --git a/drivers/clk/renesas/compound-clock.c b/drivers/clk/renesas/compound-clock.c
index 7bded274478a..fb8bf19398ba 100644
--- a/drivers/clk/renesas/compound-clock.c
+++ b/drivers/clk/renesas/compound-clock.c
@@ -47,9 +47,9 @@ static long clk_compound_rate_set_rate(struct clk *clk, ulong rate)
 {
 	return 0;	/* Set rate is not forwarded to SCP */
 }
 
-const struct clk_ops clk_compound_rate_ops = {
+const struct clk_ops_uboot clk_compound_rate_ops = {
 	.enable		= clk_compound_rate_enable,
 	.disable	= clk_compound_rate_disable,
 	.get_rate	= clk_compound_rate_get_rate,
 	.set_rate	= clk_compound_rate_set_rate,
diff --git a/drivers/clk/renesas/r8a78000-cpg.c b/drivers/clk/renesas/r8a78000-cpg.c
index 6884d8ac015f..2d437cca4f34 100644
--- a/drivers/clk/renesas/r8a78000-cpg.c
+++ b/drivers/clk/renesas/r8a78000-cpg.c
@@ -215,9 +215,9 @@ static int gen5_clk_of_xlate(struct clk *clk, struct ofnode_phandle_args *args)
 
 	return 0;
 }
 
-static const struct clk_ops gen5_clk_ops = {
+static const struct clk_ops_uboot gen5_clk_ops = {
 	.round_rate	= gen5_clk_round_rate,
 	.get_rate	= gen5_clk_get_rate,
 	.set_rate	= gen5_clk_set_rate,
 	.set_parent	= gen5_clk_set_parent,
@@ -266,9 +266,9 @@ static int gen5_clk_of_xlate(struct clk *clk, struct ofnode_phandle_args *args)
 
 	return 0;
 }
 
-static const struct clk_ops gen5_clk_ops = {
+static const struct clk_ops_uboot gen5_clk_ops = {
 	.enable		= gen5_clk_enable,
 	.disable	= gen5_clk_disable,
 	.of_xlate	= gen5_clk_of_xlate,
 };
diff --git a/drivers/clk/renesas/r9a06g032-clocks.c b/drivers/clk/renesas/r9a06g032-clocks.c
index 568275379331..ca847b8e4806 100644
--- a/drivers/clk/renesas/r9a06g032-clocks.c
+++ b/drivers/clk/renesas/r9a06g032-clocks.c
@@ -1048,9 +1048,9 @@ static int r9a06g032_clk_of_xlate(struct clk *clk, struct ofnode_phandle_args *a
 
 	return 0;
 }
 
-static const struct clk_ops r9a06g032_clk_ops = {
+static const struct clk_ops_uboot r9a06g032_clk_ops = {
 	.enable		= r9a06g032_clk_enable,
 	.disable	= r9a06g032_clk_disable,
 	.get_rate	= r9a06g032_clk_get_rate,
 	.set_rate	= r9a06g032_clk_set_rate,
diff --git a/drivers/clk/renesas/rcar-gen2-cpg.h b/drivers/clk/renesas/rcar-gen2-cpg.h
index ca7c3ed6b544..e1f075b03597 100644
--- a/drivers/clk/renesas/rcar-gen2-cpg.h
+++ b/drivers/clk/renesas/rcar-gen2-cpg.h
@@ -42,7 +42,7 @@ struct gen2_clk_priv {
 
 int gen2_clk_probe(struct udevice *dev);
 int gen2_clk_remove(struct udevice *dev);
 
-extern const struct clk_ops gen2_clk_ops;
+extern const struct clk_ops_uboot gen2_clk_ops;
 
 #endif
diff --git a/drivers/clk/renesas/rcar-gen3-cpg.h b/drivers/clk/renesas/rcar-gen3-cpg.h
index 4efb9b6ceefd..318fa9a3c741 100644
--- a/drivers/clk/renesas/rcar-gen3-cpg.h
+++ b/drivers/clk/renesas/rcar-gen3-cpg.h
@@ -165,7 +165,7 @@ struct gen3_clk_priv {
 };
 
 int gen3_cpg_bind(struct udevice *parent);
 
-extern const struct clk_ops gen3_clk_ops;
+extern const struct clk_ops_uboot gen3_clk_ops;
 
 #endif
diff --git a/drivers/clk/renesas/rzg2l-cpg.c b/drivers/clk/renesas/rzg2l-cpg.c
index b150061e53ff..66d4a73063c5 100644
--- a/drivers/clk/renesas/rzg2l-cpg.c
+++ b/drivers/clk/renesas/rzg2l-cpg.c
@@ -396,9 +396,9 @@ static long rzg2l_cpg_clk_set_rate(struct clk *clk, ulong rate)
 {
 	return rzg2l_cpg_clk_set_rate_by_id(clk->dev, clk->id, rate);
 }
 
-static const struct clk_ops rzg2l_cpg_clk_ops = {
+static const struct clk_ops_uboot rzg2l_cpg_clk_ops = {
 	.enable		= rzg2l_cpg_clk_enable,
 	.disable	= rzg2l_cpg_clk_disable,
 	.of_xlate	= rzg2l_cpg_clk_of_xlate,
 	.get_rate	= rzg2l_cpg_clk_get_rate,
diff --git a/drivers/clk/rockchip/clk_px30.c b/drivers/clk/rockchip/clk_px30.c
index 7b0e4c11b12e..748a5b0ded6a 100644
--- a/drivers/clk/rockchip/clk_px30.c
+++ b/drivers/clk/rockchip/clk_px30.c
@@ -1421,9 +1421,9 @@ static int px30_clk_enable(struct clk *clk)
 	debug("%s: unsupported clk %ld\n", __func__, clk->id);
 	return -ENOENT;
 }
 
-static struct clk_ops px30_clk_ops = {
+static struct clk_ops_uboot px30_clk_ops = {
 	.get_rate = px30_clk_get_rate,
 	.set_rate = px30_clk_set_rate,
 #if CONFIG_IS_ENABLED(OF_REAL)
 	.set_parent = px30_clk_set_parent,
@@ -1735,9 +1735,9 @@ static long px30_pmuclk_set_rate(struct clk *clk, ulong rate)
 
 	return ret;
 }
 
-static struct clk_ops px30_pmuclk_ops = {
+static struct clk_ops_uboot px30_pmuclk_ops = {
 	.get_rate = px30_pmuclk_get_rate,
 	.set_rate = px30_pmuclk_set_rate,
 };
 
diff --git a/drivers/clk/rockchip/clk_rk3036.c b/drivers/clk/rockchip/clk_rk3036.c
index edacf4a4361b..c0aa23825410 100644
--- a/drivers/clk/rockchip/clk_rk3036.c
+++ b/drivers/clk/rockchip/clk_rk3036.c
@@ -311,9 +311,9 @@ static long rk3036_clk_set_rate(struct clk *clk, ulong rate)
 
 	return new_rate;
 }
 
-static struct clk_ops rk3036_clk_ops = {
+static struct clk_ops_uboot rk3036_clk_ops = {
 	.get_rate	= rk3036_clk_get_rate,
 	.set_rate	= rk3036_clk_set_rate,
 };
 
diff --git a/drivers/clk/rockchip/clk_rk3066.c b/drivers/clk/rockchip/clk_rk3066.c
index 45701c1b7b0f..ce7c5956df31 100644
--- a/drivers/clk/rockchip/clk_rk3066.c
+++ b/drivers/clk/rockchip/clk_rk3066.c
@@ -624,9 +624,9 @@ static int rk3066_clk_disable(struct clk *clk)
 
 	return 0;
 }
 
-static struct clk_ops rk3066_clk_ops = {
+static struct clk_ops_uboot rk3066_clk_ops = {
 	.disable	= rk3066_clk_disable,
 	.enable	= rk3066_clk_enable,
 	.get_rate	= rk3066_clk_get_rate,
 	.set_rate	= rk3066_clk_set_rate,
diff --git a/drivers/clk/rockchip/clk_rk3128.c b/drivers/clk/rockchip/clk_rk3128.c
index 7ea474877ed7..0d132a1624c0 100644
--- a/drivers/clk/rockchip/clk_rk3128.c
+++ b/drivers/clk/rockchip/clk_rk3128.c
@@ -539,9 +539,9 @@ static long rk3128_clk_set_rate(struct clk *clk, ulong rate)
 
 	return new_rate;
 }
 
-static struct clk_ops rk3128_clk_ops = {
+static struct clk_ops_uboot rk3128_clk_ops = {
 	.get_rate	= rk3128_clk_get_rate,
 	.set_rate	= rk3128_clk_set_rate,
 };
 
diff --git a/drivers/clk/rockchip/clk_rk3188.c b/drivers/clk/rockchip/clk_rk3188.c
index 6d593a35e5c9..d54a5dbb14b8 100644
--- a/drivers/clk/rockchip/clk_rk3188.c
+++ b/drivers/clk/rockchip/clk_rk3188.c
@@ -530,9 +530,9 @@ static long rk3188_clk_set_rate(struct clk *clk, ulong rate)
 
 	return new_rate;
 }
 
-static struct clk_ops rk3188_clk_ops = {
+static struct clk_ops_uboot rk3188_clk_ops = {
 	.get_rate	= rk3188_clk_get_rate,
 	.set_rate	= rk3188_clk_set_rate,
 };
 
diff --git a/drivers/clk/rockchip/clk_rk322x.c b/drivers/clk/rockchip/clk_rk322x.c
index 25f97011a4c6..fb438c6fabee 100644
--- a/drivers/clk/rockchip/clk_rk322x.c
+++ b/drivers/clk/rockchip/clk_rk322x.c
@@ -467,9 +467,9 @@ static int rk322x_clk_set_parent(struct clk *clk, struct clk *parent)
 	debug("%s: unsupported clk %ld\n", __func__, clk->id);
 	return -ENOENT;
 }
 
-static struct clk_ops rk322x_clk_ops = {
+static struct clk_ops_uboot rk322x_clk_ops = {
 	.get_rate	= rk322x_clk_get_rate,
 	.set_rate	= rk322x_clk_set_rate,
 	.set_parent	= rk322x_clk_set_parent,
 };
diff --git a/drivers/clk/rockchip/clk_rk3288.c b/drivers/clk/rockchip/clk_rk3288.c
index d93f2206157e..10aed7c757a6 100644
--- a/drivers/clk/rockchip/clk_rk3288.c
+++ b/drivers/clk/rockchip/clk_rk3288.c
@@ -945,9 +945,9 @@ static int __maybe_unused rk3288_clk_set_parent(struct clk *clk, struct clk *par
 	debug("%s: unsupported clk %ld\n", __func__, clk->id);
 	return -ENOENT;
 }
 
-static struct clk_ops rk3288_clk_ops = {
+static struct clk_ops_uboot rk3288_clk_ops = {
 	.get_rate	= rk3288_clk_get_rate,
 	.set_rate	= rk3288_clk_set_rate,
 #if CONFIG_IS_ENABLED(OF_REAL)
 	.set_parent	= rk3288_clk_set_parent,
diff --git a/drivers/clk/rockchip/clk_rk3308.c b/drivers/clk/rockchip/clk_rk3308.c
index 7f409a4a0a93..a9604a75d244 100644
--- a/drivers/clk/rockchip/clk_rk3308.c
+++ b/drivers/clk/rockchip/clk_rk3308.c
@@ -1125,9 +1125,9 @@ static int __maybe_unused rk3308_clk_set_parent(struct clk *clk, struct clk *par
 	return -ENOENT;
 }
 #endif
 
-static struct clk_ops rk3308_clk_ops = {
+static struct clk_ops_uboot rk3308_clk_ops = {
 	.get_rate = rk3308_clk_get_rate,
 	.set_rate = rk3308_clk_set_rate,
 #if CONFIG_IS_ENABLED(OF_REAL)
 	.set_parent = rk3308_clk_set_parent,
diff --git a/drivers/clk/rockchip/clk_rk3328.c b/drivers/clk/rockchip/clk_rk3328.c
index d881f8bc33b6..b251a48e17f5 100644
--- a/drivers/clk/rockchip/clk_rk3328.c
+++ b/drivers/clk/rockchip/clk_rk3328.c
@@ -886,9 +886,9 @@ static int rk3328_clk_set_parent(struct clk *clk, struct clk *parent)
 	debug("%s: unsupported clk %ld\n", __func__, clk->id);
 	return -ENOENT;
 }
 
-static struct clk_ops rk3328_clk_ops = {
+static struct clk_ops_uboot rk3328_clk_ops = {
 	.get_rate = rk3328_clk_get_rate,
 	.set_rate = rk3328_clk_set_rate,
 	.set_parent = rk3328_clk_set_parent,
 };
diff --git a/drivers/clk/rockchip/clk_rk3368.c b/drivers/clk/rockchip/clk_rk3368.c
index 5fda78f5bff9..d056ed01e81d 100644
--- a/drivers/clk/rockchip/clk_rk3368.c
+++ b/drivers/clk/rockchip/clk_rk3368.c
@@ -569,9 +569,9 @@ static int __maybe_unused rk3368_clk_set_parent(struct clk *clk, struct clk *par
 	debug("%s: unsupported clk %ld\n", __func__, clk->id);
 	return -ENOENT;
 }
 
-static struct clk_ops rk3368_clk_ops = {
+static struct clk_ops_uboot rk3368_clk_ops = {
 	.get_rate = rk3368_clk_get_rate,
 	.set_rate = rk3368_clk_set_rate,
 #if CONFIG_IS_ENABLED(OF_REAL)
 	.set_parent = rk3368_clk_set_parent,
diff --git a/drivers/clk/rockchip/clk_rk3399.c b/drivers/clk/rockchip/clk_rk3399.c
index f9df883020f2..3c736ce0de73 100644
--- a/drivers/clk/rockchip/clk_rk3399.c
+++ b/drivers/clk/rockchip/clk_rk3399.c
@@ -1363,9 +1363,9 @@ static int rk3399_clk_disable(struct clk *clk)
 
 	return 0;
 }
 
-static struct clk_ops rk3399_clk_ops = {
+static struct clk_ops_uboot rk3399_clk_ops = {
 	.get_rate = rk3399_clk_get_rate,
 	.set_rate = rk3399_clk_set_rate,
 #if CONFIG_IS_ENABLED(OF_REAL)
 	.set_parent = rk3399_clk_set_parent,
@@ -1651,9 +1651,9 @@ static long rk3399_pmuclk_set_rate(struct clk *clk, ulong rate)
 
 	return ret;
 }
 
-static struct clk_ops rk3399_pmuclk_ops = {
+static struct clk_ops_uboot rk3399_pmuclk_ops = {
 	.get_rate = rk3399_pmuclk_get_rate,
 	.set_rate = rk3399_pmuclk_set_rate,
 };
 
diff --git a/drivers/clk/rockchip/clk_rk3506.c b/drivers/clk/rockchip/clk_rk3506.c
index 140b7410f88a..5f8c4c7dbee5 100644
--- a/drivers/clk/rockchip/clk_rk3506.c
+++ b/drivers/clk/rockchip/clk_rk3506.c
@@ -1045,9 +1045,9 @@ static long rk3506_clk_set_rate(struct clk *clk, ulong rate)
 
 	return ret;
 };
 
-static struct clk_ops rk3506_clk_ops = {
+static struct clk_ops_uboot rk3506_clk_ops = {
 	.get_rate = rk3506_clk_get_rate,
 	.set_rate = rk3506_clk_set_rate,
 };
 
diff --git a/drivers/clk/rockchip/clk_rk3528.c b/drivers/clk/rockchip/clk_rk3528.c
index d390b60fb09a..fda99576671c 100644
--- a/drivers/clk/rockchip/clk_rk3528.c
+++ b/drivers/clk/rockchip/clk_rk3528.c
@@ -1545,9 +1545,9 @@ static long rk3528_clk_set_rate(struct clk *clk, ulong rate)
 
 	return ret;
 };
 
-static struct clk_ops rk3528_clk_ops = {
+static struct clk_ops_uboot rk3528_clk_ops = {
 	.get_rate = rk3528_clk_get_rate,
 	.set_rate = rk3528_clk_set_rate,
 };
 
diff --git a/drivers/clk/rockchip/clk_rk3568.c b/drivers/clk/rockchip/clk_rk3568.c
index 8c43373542e7..a88b64f374b3 100644
--- a/drivers/clk/rockchip/clk_rk3568.c
+++ b/drivers/clk/rockchip/clk_rk3568.c
@@ -456,9 +456,9 @@ static int rk3568_pmuclk_set_parent(struct clk *clk, struct clk *parent)
 		return -ENOENT;
 	}
 }
 
-static struct clk_ops rk3568_pmuclk_ops = {
+static struct clk_ops_uboot rk3568_pmuclk_ops = {
 	.get_rate = rk3568_pmuclk_get_rate,
 	.set_rate = rk3568_pmuclk_set_rate,
 	.set_parent = rk3568_pmuclk_set_parent,
 };
@@ -2860,9 +2860,9 @@ static int rk3568_clk_set_parent(struct clk *clk, struct clk *parent)
 	return 0;
 }
 #endif
 
-static struct clk_ops rk3568_clk_ops = {
+static struct clk_ops_uboot rk3568_clk_ops = {
 	.get_rate = rk3568_clk_get_rate,
 	.set_rate = rk3568_clk_set_rate,
 #if (CONFIG_IS_ENABLED(OF_CONTROL)) || (!CONFIG_IS_ENABLED(OF_PLATDATA))
 	.set_parent = rk3568_clk_set_parent,
diff --git a/drivers/clk/rockchip/clk_rk3576.c b/drivers/clk/rockchip/clk_rk3576.c
index 83d4eaae2ce0..4baeafb4da2b 100644
--- a/drivers/clk/rockchip/clk_rk3576.c
+++ b/drivers/clk/rockchip/clk_rk3576.c
@@ -2407,9 +2407,9 @@ static int rk3576_clk_set_parent(struct clk *clk, struct clk *parent)
 	return 0;
 }
 #endif
 
-static struct clk_ops rk3576_clk_ops = {
+static struct clk_ops_uboot rk3576_clk_ops = {
 	.get_rate = rk3576_clk_get_rate,
 	.set_rate = rk3576_clk_set_rate,
 #if (IS_ENABLED(OF_CONTROL)) || (!IS_ENABLED(OF_PLATDATA))
 	.set_parent = rk3576_clk_set_parent,
diff --git a/drivers/clk/rockchip/clk_rk3588.c b/drivers/clk/rockchip/clk_rk3588.c
index a736eb0c6de0..0c8b86dc01b4 100644
--- a/drivers/clk/rockchip/clk_rk3588.c
+++ b/drivers/clk/rockchip/clk_rk3588.c
@@ -1909,9 +1909,9 @@ static int rk3588_clk_set_parent(struct clk *clk, struct clk *parent)
 	return 0;
 }
 #endif
 
-static struct clk_ops rk3588_clk_ops = {
+static struct clk_ops_uboot rk3588_clk_ops = {
 	.get_rate = rk3588_clk_get_rate,
 	.set_rate = rk3588_clk_set_rate,
 #if (CONFIG_IS_ENABLED(OF_CONTROL)) || (!CONFIG_IS_ENABLED(OF_PLATDATA))
 	.set_parent = rk3588_clk_set_parent,
@@ -2150,9 +2150,9 @@ static int rk3588_scru_clk_bind(struct udevice *dev)
 
 	return 0;
 }
 
-static const struct clk_ops rk3588_scru_clk_ops = {
+static const struct clk_ops_uboot rk3588_scru_clk_ops = {
 	.get_rate = rk3588_scru_clk_get_rate,
 	.set_rate = rk3588_scru_clk_set_rate,
 };
 
diff --git a/drivers/clk/rockchip/clk_rv1108.c b/drivers/clk/rockchip/clk_rv1108.c
index 1e477bf52180..9e9022cd6fe3 100644
--- a/drivers/clk/rockchip/clk_rv1108.c
+++ b/drivers/clk/rockchip/clk_rv1108.c
@@ -621,9 +621,9 @@ static long rv1108_clk_set_rate(struct clk *clk, ulong rate)
 
 	return new_rate;
 }
 
-static const struct clk_ops rv1108_clk_ops = {
+static const struct clk_ops_uboot rv1108_clk_ops = {
 	.get_rate	= rv1108_clk_get_rate,
 	.set_rate	= rv1108_clk_set_rate,
 };
 
diff --git a/drivers/clk/rockchip/clk_rv1126.c b/drivers/clk/rockchip/clk_rv1126.c
index c5a43412cc21..eadc76491220 100644
--- a/drivers/clk/rockchip/clk_rv1126.c
+++ b/drivers/clk/rockchip/clk_rv1126.c
@@ -468,9 +468,9 @@ static int rv1126_pmuclk_set_parent(struct clk *clk, struct clk *parent)
 		return -ENOENT;
 	}
 }
 
-static struct clk_ops rv1126_pmuclk_ops = {
+static struct clk_ops_uboot rv1126_pmuclk_ops = {
 	.get_rate = rv1126_pmuclk_get_rate,
 	.set_rate = rv1126_pmuclk_set_rate,
 	.set_parent = rv1126_pmuclk_set_parent,
 };
@@ -1697,9 +1697,9 @@ static int rv1126_clk_set_parent(struct clk *clk, struct clk *parent)
 	return 0;
 }
 #endif
 
-static struct clk_ops rv1126_clk_ops = {
+static struct clk_ops_uboot rv1126_clk_ops = {
 	.get_rate = rv1126_clk_get_rate,
 	.set_rate = rv1126_clk_set_rate,
 #if CONFIG_IS_ENABLED(OF_CONTROL) && !CONFIG_IS_ENABLED(OF_PLATDATA)
 	.set_parent = rv1126_clk_set_parent,
diff --git a/drivers/clk/sifive/sifive-prci.c b/drivers/clk/sifive/sifive-prci.c
index 63d514697092..f8e9d77e18fe 100644
--- a/drivers/clk/sifive/sifive-prci.c
+++ b/drivers/clk/sifive/sifive-prci.c
@@ -701,9 +701,9 @@ static int sifive_prci_probe(struct udevice *dev)
 
 	return 0;
 }
 
-static struct clk_ops sifive_prci_ops = {
+static struct clk_ops_uboot sifive_prci_ops = {
 	.set_rate = sifive_prci_set_rate,
 	.get_rate = sifive_prci_get_rate,
 	.enable = sifive_prci_enable,
 	.disable = sifive_prci_disable,
diff --git a/drivers/clk/sophgo/clk-cv1800b.c b/drivers/clk/sophgo/clk-cv1800b.c
index b14a4258a6c6..f1906c918788 100644
--- a/drivers/clk/sophgo/clk-cv1800b.c
+++ b/drivers/clk/sophgo/clk-cv1800b.c
@@ -733,9 +733,9 @@ static int cv1800b_clk_set_parent(struct clk *clk, struct clk *parent)
 		return err;
 	return clk_set_parent(c, p);
 }
 
-const struct clk_ops cv1800b_clk_ops = {
+const struct clk_ops_uboot cv1800b_clk_ops = {
 	.enable = cv1800b_clk_enable,
 	.disable = cv1800b_clk_disable,
 	.get_rate = cv1800b_clk_get_rate,
 	.set_rate = cv1800b_clk_set_rate,
diff --git a/drivers/clk/sophgo/clk-ip.c b/drivers/clk/sophgo/clk-ip.c
index 147d01951513..78ba582b4096 100644
--- a/drivers/clk/sophgo/clk-ip.c
+++ b/drivers/clk/sophgo/clk-ip.c
@@ -47,9 +47,9 @@ static ulong gate_get_rate(struct clk *clk)
 {
 	return clk_get_parent_rate(clk);
 }
 
-const struct clk_ops cv1800b_clk_gate_ops = {
+const struct clk_ops_uboot cv1800b_clk_gate_ops = {
 	.disable = gate_disable,
 	.enable = gate_enable,
 	.get_rate = gate_get_rate,
 };
@@ -109,9 +109,9 @@ static long div_set_rate(struct clk *clk, ulong rate)
 
 	return DIV_ROUND_UP_ULL(parent_rate, val);
 }
 
-const struct clk_ops cv1800b_clk_div_ops = {
+const struct clk_ops_uboot cv1800b_clk_div_ops = {
 	.disable = div_disable,
 	.enable = div_enable,
 	.get_rate = div_get_rate,
 	.set_rate = div_set_rate,
@@ -162,9 +162,9 @@ static int bypass_div_set_parent(struct clk *clk, struct clk *pclk)
 	cv1800b_clk_clrbit(div->div.base, &div->bypass);
 	return 0;
 }
 
-const struct clk_ops cv1800b_clk_bypass_div_ops = {
+const struct clk_ops_uboot cv1800b_clk_bypass_div_ops = {
 	.disable = div_disable,
 	.enable = div_enable,
 	.get_rate = bypass_div_get_rate,
 	.set_rate = bypass_div_set_rate,
@@ -202,9 +202,9 @@ static ulong fixed_div_get_rate(struct clk *clk)
 
 	return DIV_ROUND_UP_ULL(clk_get_parent_rate(clk), div->div);
 }
 
-const struct clk_ops cv1800b_clk_fixed_div_ops = {
+const struct clk_ops_uboot cv1800b_clk_fixed_div_ops = {
 	.disable = fixed_div_disable,
 	.enable = fixed_div_enable,
 	.get_rate = fixed_div_get_rate,
 };
@@ -246,9 +246,9 @@ static int bypass_fixed_div_set_parent(struct clk *clk, struct clk *pclk)
 	cv1800b_clk_clrbit(div->div.base, &div->bypass);
 	return 0;
 }
 
-const struct clk_ops cv1800b_clk_bypass_fixed_div_ops = {
+const struct clk_ops_uboot cv1800b_clk_bypass_fixed_div_ops = {
 	.disable = fixed_div_disable,
 	.enable = fixed_div_enable,
 	.get_rate = bypass_fixed_div_get_rate,
 	.set_parent = bypass_fixed_div_set_parent,
@@ -319,9 +319,9 @@ static int mux_set_parent(struct clk *clk, struct clk *pclk)
 	cv1800b_clk_setfield(mux->base, &mux->mux, index);
 	return 0;
 }
 
-const struct clk_ops cv1800b_clk_mux_ops = {
+const struct clk_ops_uboot cv1800b_clk_mux_ops = {
 	.disable = mux_disable,
 	.enable = mux_enable,
 	.get_rate = mux_get_rate,
 	.set_rate = mux_set_rate,
@@ -377,9 +377,9 @@ static int bypass_mux_set_parent(struct clk *clk, struct clk *pclk)
 	cv1800b_clk_setfield(mux->mux.base, &mux->mux.mux, index);
 	return 0;
 }
 
-const struct clk_ops cv1800b_clk_bypass_mux_ops = {
+const struct clk_ops_uboot cv1800b_clk_bypass_mux_ops = {
 	.disable = mux_disable,
 	.enable = mux_enable,
 	.get_rate = bypass_mux_get_rate,
 	.set_rate = bypass_mux_set_rate,
@@ -488,9 +488,9 @@ static int mmux_set_parent(struct clk *clk, struct clk *pclk)
 	cv1800b_clk_setfield(mmux->base, &mmux->mux[clk_sel], index);
 	return 0;
 }
 
-const struct clk_ops cv1800b_clk_mmux_ops = {
+const struct clk_ops_uboot cv1800b_clk_mmux_ops = {
 	.disable = mmux_disable,
 	.enable = mmux_enable,
 	.get_rate = mmux_get_rate,
 	.set_rate = mmux_set_rate,
@@ -578,9 +578,9 @@ static long aclk_set_rate(struct clk *clk, ulong rate)
 
 	return DIV_ROUND_UP_ULL(parent_rate * n, m * 2);
 }
 
-const struct clk_ops cv1800b_clk_audio_ops = {
+const struct clk_ops_uboot cv1800b_clk_audio_ops = {
 	.disable = aclk_disable,
 	.enable = aclk_enable,
 	.get_rate = aclk_get_rate,
 	.set_rate = aclk_set_rate,
diff --git a/drivers/clk/sophgo/clk-ip.h b/drivers/clk/sophgo/clk-ip.h
index 09d15d86dc9a..b2ad044523c8 100644
--- a/drivers/clk/sophgo/clk-ip.h
+++ b/drivers/clk/sophgo/clk-ip.h
@@ -274,15 +274,15 @@ struct cv1800b_clk_audio {
 		.n = CV1800B_CLK_REGFIELD(_n_offset, _n_shift,		\
 					  _n_width),			\
 	}
 
-extern const struct clk_ops cv1800b_clk_gate_ops;
-extern const struct clk_ops cv1800b_clk_div_ops;
-extern const struct clk_ops cv1800b_clk_bypass_div_ops;
-extern const struct clk_ops cv1800b_clk_fixed_div_ops;
-extern const struct clk_ops cv1800b_clk_bypass_fixed_div_ops;
-extern const struct clk_ops cv1800b_clk_mux_ops;
-extern const struct clk_ops cv1800b_clk_bypass_mux_ops;
-extern const struct clk_ops cv1800b_clk_mmux_ops;
-extern const struct clk_ops cv1800b_clk_audio_ops;
+extern const struct clk_ops_uboot cv1800b_clk_gate_ops;
+extern const struct clk_ops_uboot cv1800b_clk_div_ops;
+extern const struct clk_ops_uboot cv1800b_clk_bypass_div_ops;
+extern const struct clk_ops_uboot cv1800b_clk_fixed_div_ops;
+extern const struct clk_ops_uboot cv1800b_clk_bypass_fixed_div_ops;
+extern const struct clk_ops_uboot cv1800b_clk_mux_ops;
+extern const struct clk_ops_uboot cv1800b_clk_bypass_mux_ops;
+extern const struct clk_ops_uboot cv1800b_clk_mmux_ops;
+extern const struct clk_ops_uboot cv1800b_clk_audio_ops;
 
 #endif /* __CLK_SOPHGO_IP_H__ */
diff --git a/drivers/clk/sophgo/clk-pll.c b/drivers/clk/sophgo/clk-pll.c
index 770ddcd4b5f3..72dfead33dd1 100644
--- a/drivers/clk/sophgo/clk-pll.c
+++ b/drivers/clk/sophgo/clk-pll.c
@@ -111,9 +111,9 @@ static long cv1800b_ipll_set_rate(struct clk *clk, ulong rate)
 
 	return -EINVAL;
 }
 
-const struct clk_ops cv1800b_ipll_ops = {
+const struct clk_ops_uboot cv1800b_ipll_ops = {
 	.enable = cv1800b_ipll_enable,
 	.disable = cv1800b_ipll_disable,
 	.get_rate = cv1800b_ipll_get_rate,
 	.set_rate = cv1800b_ipll_set_rate,
@@ -258,9 +258,9 @@ static int cv1800b_fpll_set_parent(struct clk *clk, struct clk *parent)
 
 	return 0;
 }
 
-const struct clk_ops cv1800b_fpll_ops = {
+const struct clk_ops_uboot cv1800b_fpll_ops = {
 	.enable = cv1800b_ipll_enable,
 	.disable = cv1800b_ipll_disable,
 	.get_rate = cv1800b_fpll_get_rate,
 	.set_rate = cv1800b_fpll_set_rate,
diff --git a/drivers/clk/sophgo/clk-pll.h b/drivers/clk/sophgo/clk-pll.h
index bea9bd8a4370..382209fd0e2e 100644
--- a/drivers/clk/sophgo/clk-pll.h
+++ b/drivers/clk/sophgo/clk-pll.h
@@ -67,8 +67,8 @@ struct cv1800b_clk_fpll {
 			.set = _syn_set_offset,					\
 		},								\
 	}
 
-extern const struct clk_ops cv1800b_ipll_ops;
-extern const struct clk_ops cv1800b_fpll_ops;
+extern const struct clk_ops_uboot cv1800b_ipll_ops;
+extern const struct clk_ops_uboot cv1800b_fpll_ops;
 
 #endif /* __clk_SOPHGO_PLL_H__ */
diff --git a/drivers/clk/spacemit/clk-k1.c b/drivers/clk/spacemit/clk-k1.c
index 20b8595aa3c4..36e17aafc301 100644
--- a/drivers/clk/spacemit/clk-k1.c
+++ b/drivers/clk/spacemit/clk-k1.c
@@ -1555,9 +1555,9 @@ static int clk_k1_disable(struct clk *clk)
 	return ret;
 }
 
 #define K1_CLK_OPS(name)				\
-static const struct clk_ops k1_##name##_clk_ops = {	\
+static const struct clk_ops_uboot k1_##name##_clk_ops = {	\
 		.set_rate = ccf_clk_set_rate,		\
 		.get_rate = ccf_clk_get_rate,		\
 		.enable = clk_k1_enable,		\
 		.disable = clk_k1_disable,		\
diff --git a/drivers/clk/spacemit/clk-k3.c b/drivers/clk/spacemit/clk-k3.c
index f4f1bb7bf047..e427db354e73 100644
--- a/drivers/clk/spacemit/clk-k3.c
+++ b/drivers/clk/spacemit/clk-k3.c
@@ -1929,9 +1929,9 @@ static int k3_dciu_clk_of_xlate(struct clk *clk, struct ofnode_phandle_args *arg
 	return 0;
 }
 
 #define K3_CLK_OPS(name)				\
-static const struct clk_ops k3_##name##_clk_ops = {	\
+static const struct clk_ops_uboot k3_##name##_clk_ops = {	\
 		.set_rate = ccf_clk_set_rate,		\
 		.get_rate = ccf_clk_get_rate,		\
 		.enable = ccf_clk_enable,		\
 		.disable = ccf_clk_disable,		\
diff --git a/drivers/clk/spacemit/clk_ddn.c b/drivers/clk/spacemit/clk_ddn.c
index f33076ff0c16..bfac15bf9615 100644
--- a/drivers/clk/spacemit/clk_ddn.c
+++ b/drivers/clk/spacemit/clk_ddn.c
@@ -71,9 +71,9 @@ static long ccu_ddn_set_rate(struct clk *clk, unsigned long rate)
 
 	return 0;
 }
 
-static const struct clk_ops spacemit_clk_ddn_ops = {
+static const struct clk_ops_uboot spacemit_clk_ddn_ops = {
 	.get_rate = ccu_ddn_recalc_rate,
 	.set_rate = ccu_ddn_set_rate,
 };
 
diff --git a/drivers/clk/spacemit/clk_mix.c b/drivers/clk/spacemit/clk_mix.c
index 291a8a9f1a8e..5f5d247c63be 100644
--- a/drivers/clk/spacemit/clk_mix.c
+++ b/drivers/clk/spacemit/clk_mix.c
@@ -236,9 +236,9 @@ int spacemit_gate_init(struct ccu_common *common)
 	return clk_register(clk, UBOOT_DM_SPACEMIT_CLK_GATE,
 			    common->name, common->parents[0]);
 }
 
-static const struct clk_ops spacemit_clk_gate_ops = {
+static const struct clk_ops_uboot spacemit_clk_gate_ops = {
 	.disable	= ccu_gate_disable,
 	.enable		= ccu_gate_enable,
 	.get_rate	= clk_generic_get_rate,
 };
@@ -257,9 +257,9 @@ int spacemit_factor_init(struct ccu_common *common)
 	return clk_register(clk, UBOOT_DM_SPACEMIT_CLK_FACTOR,
 			    common->name, common->parents[0]);
 }
 
-static const struct clk_ops spacemit_clk_factor_ops = {
+static const struct clk_ops_uboot spacemit_clk_factor_ops = {
 	.get_rate	= ccu_factor_recalc_rate,
 };
 
 U_BOOT_DRIVER(spacemit_clk_factor) = {
@@ -281,9 +281,9 @@ int spacemit_mux_init(struct ccu_common *common)
 	return clk_register(clk, UBOOT_DM_SPACEMIT_CLK_MUX,
 			    common->name, common->parents[index]);
 }
 
-static const struct clk_ops spacemit_clk_mux_ops = {
+static const struct clk_ops_uboot spacemit_clk_mux_ops = {
 	.set_parent	= ccu_mux_set_parent,
 	.get_rate	= clk_generic_get_rate,
 };
 
@@ -301,9 +301,9 @@ int spacemit_div_init(struct ccu_common *common)
 	return clk_register(clk, UBOOT_DM_SPACEMIT_CLK_DIV,
 			    common->name, common->parents[0]);
 }
 
-static const struct clk_ops spacemit_clk_div_ops = {
+static const struct clk_ops_uboot spacemit_clk_div_ops = {
 	.get_rate	= ccu_div_recalc_rate,
 	.set_rate	= ccu_mix_set_rate,
 };
 
@@ -321,9 +321,9 @@ int spacemit_factor_gate_init(struct ccu_common *common)
 	return clk_register(clk, UBOOT_DM_SPACEMIT_CLK_FACTOR_GATE,
 			    common->name, common->parents[0]);
 }
 
-static const struct clk_ops spacemit_clk_factor_gate_ops = {
+static const struct clk_ops_uboot spacemit_clk_factor_gate_ops = {
 	.disable	= ccu_gate_disable,
 	.enable		= ccu_gate_enable,
 	.get_rate	= ccu_factor_recalc_rate,
 };
@@ -347,9 +347,9 @@ int spacemit_mux_gate_init(struct ccu_common *common)
 	return clk_register(clk, UBOOT_DM_SPACEMIT_CLK_MUX_GATE,
 			    common->name, common->parents[index]);
 }
 
-static const struct clk_ops spacemit_clk_mux_gate_ops = {
+static const struct clk_ops_uboot spacemit_clk_mux_gate_ops = {
 	.disable	= ccu_gate_disable,
 	.enable		= ccu_gate_enable,
 	.set_parent	= ccu_mux_set_parent,
 	.get_rate	= clk_generic_get_rate,
@@ -369,9 +369,9 @@ int spacemit_div_gate_init(struct ccu_common *common)
 	return clk_register(clk, UBOOT_DM_SPACEMIT_CLK_DIV_GATE,
 			    common->name, common->parents[0]);
 }
 
-static const struct clk_ops spacemit_clk_div_gate_ops = {
+static const struct clk_ops_uboot spacemit_clk_div_gate_ops = {
 	.disable	= ccu_gate_disable,
 	.enable		= ccu_gate_enable,
 	.get_rate	= ccu_div_recalc_rate,
 	.set_rate	= ccu_mix_set_rate,
@@ -396,9 +396,9 @@ int spacemit_mux_div_init(struct ccu_common *common)
 	return clk_register(clk, UBOOT_DM_SPACEMIT_CLK_MUX_DIV,
 			    common->name, common->parents[index]);
 }
 
-static const struct clk_ops spacemit_clk_mux_div_ops = {
+static const struct clk_ops_uboot spacemit_clk_mux_div_ops = {
 	.set_parent	= ccu_mux_set_parent,
 	.get_rate	= ccu_div_recalc_rate,
 	.set_rate	= ccu_mix_set_rate,
 };
@@ -422,9 +422,9 @@ int spacemit_mux_div_gate_init(struct ccu_common *common)
 	return clk_register(clk, UBOOT_DM_SPACEMIT_CLK_MUX_DIV_GATE,
 			    common->name, common->parents[index]);
 }
 
-static const struct clk_ops spacemit_clk_mux_div_gate_ops = {
+static const struct clk_ops_uboot spacemit_clk_mux_div_gate_ops = {
 	.disable	= ccu_gate_disable,
 	.enable		= ccu_gate_enable,
 	.set_parent	= ccu_mux_set_parent,
 	.get_rate	= ccu_div_recalc_rate,
diff --git a/drivers/clk/spacemit/clk_pll.c b/drivers/clk/spacemit/clk_pll.c
index 460b981dc347..811c30ec2294 100644
--- a/drivers/clk/spacemit/clk_pll.c
+++ b/drivers/clk/spacemit/clk_pll.c
@@ -125,9 +125,9 @@ static unsigned long ccu_pll_recalc_rate(struct clk *clk)
 
 	return entry ? entry->rate : 0;
 }
 
-static const struct clk_ops spacemit_clk_pll_ops = {
+static const struct clk_ops_uboot spacemit_clk_pll_ops = {
 	.enable = ccu_pll_enable,
 	.disable = ccu_pll_disable,
 	.set_rate = ccu_pll_set_rate,
 	.get_rate = ccu_pll_recalc_rate,
@@ -243,9 +243,9 @@ static unsigned long ccu_plla_recalc_rate(struct clk *clk)
 
 	return entry ? entry->rate : 0;
 }
 
-static const struct clk_ops spacemit_clk_plla_ops = {
+static const struct clk_ops_uboot spacemit_clk_plla_ops = {
 	.enable = ccu_plla_enable,
 	.disable = ccu_plla_disable,
 	.set_rate = ccu_plla_set_rate,
 	.get_rate = ccu_plla_recalc_rate,
diff --git a/drivers/clk/starfive/clk-jh7110-pll.c b/drivers/clk/starfive/clk-jh7110-pll.c
index f24f325414d2..e9299aceee17 100644
--- a/drivers/clk/starfive/clk-jh7110-pll.c
+++ b/drivers/clk/starfive/clk-jh7110-pll.c
@@ -313,9 +313,9 @@ static long jh7110_pllx_set_rate(struct clk *clk, ulong drate)
 
 	return jh7110_pllx_recalc_rate(clk);
 }
 
-static const struct clk_ops jh7110_clk_pllx_ops = {
+static const struct clk_ops_uboot jh7110_clk_pllx_ops = {
 	.set_rate	= jh7110_pllx_set_rate,
 	.get_rate	= jh7110_pllx_recalc_rate,
 };
 
diff --git a/drivers/clk/starfive/clk.h b/drivers/clk/starfive/clk.h
index 9d20ed0bbaba..c0bb740f5e13 100644
--- a/drivers/clk/starfive/clk.h
+++ b/drivers/clk/starfive/clk.h
@@ -10,9 +10,9 @@
 /* the number of fixed clocks in DTS */
 #define JH7110_EXTCLK_END	12
 
 #define _JH7110_CLK_OPS(_name)					\
-static const struct clk_ops jh7110_##_name##_clk_ops = {	\
+static const struct clk_ops_uboot jh7110_##_name##_clk_ops = {	\
 	.set_rate = ccf_clk_set_rate,				\
 	.get_rate = ccf_clk_get_rate,				\
 	.set_parent = ccf_clk_set_parent,			\
 	.enable = ccf_clk_enable,				\
diff --git a/drivers/clk/stm32/clk-stm32-core.c b/drivers/clk/stm32/clk-stm32-core.c
index 11e6d9347d88..9b34ff9d02a7 100644
--- a/drivers/clk/stm32/clk-stm32-core.c
+++ b/drivers/clk/stm32/clk-stm32-core.c
@@ -120,16 +120,16 @@ ulong clk_stm32_get_rate_by_index(struct udevice *dev, int index)
 
 	return 0;
 }
 
-static const struct clk_ops *clk_dev_ops(struct udevice *dev)
+static const struct clk_ops_uboot *clk_dev_ops(struct udevice *dev)
 {
-	return (const struct clk_ops *)dev->driver->ops;
+	return (const struct clk_ops_uboot *)dev->driver->ops;
 }
 
 static int stm32_clk_endisable(struct clk *clk, bool enable)
 {
-	const struct clk_ops *ops;
+	const struct clk_ops_uboot *ops;
 	struct clk *c = NULL;
 
 	if (!clk->id || clk_get_by_id(clk->id, &c))
 		return -ENOENT;
@@ -152,9 +152,9 @@ static int stm32_clk_disable(struct clk *clk)
 }
 
 static ulong stm32_clk_get_rate(struct clk *clk)
 {
-	const struct clk_ops *ops;
+	const struct clk_ops_uboot *ops;
 	struct clk *c = NULL;
 
 	if (!clk->id || clk_get_by_id(clk->id, &c))
 		return -ENOENT;
@@ -179,9 +179,9 @@ static long stm32_clk_set_rate(struct clk *clk, unsigned long clk_rate)
 	 */
 	return clk_set_rate(c, clk_rate);
 }
 
-const struct clk_ops stm32_clk_ops = {
+const struct clk_ops_uboot stm32_clk_ops = {
 	.enable = stm32_clk_enable,
 	.disable = stm32_clk_disable,
 	.get_rate = stm32_clk_get_rate,
 	.set_rate = stm32_clk_set_rate,
@@ -237,9 +237,9 @@ static int clk_stm32_gate_disable(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops clk_stm32_gate_ops = {
+static const struct clk_ops_uboot clk_stm32_gate_ops = {
 	.enable = clk_stm32_gate_enable,
 	.disable = clk_stm32_gate_disable,
 	.get_rate = clk_generic_get_rate,
 };
@@ -302,13 +302,13 @@ clk_stm32_register_composite(struct udevice *dev,
 	struct clk_mux *mux = NULL;
 	struct clk_stm32_gate *gate = NULL;
 	struct clk_divider *div = NULL;
 	struct clk *mux_clk = NULL;
-	const struct clk_ops *mux_ops = NULL;
+	const struct clk_ops_uboot *mux_ops = NULL;
 	struct clk *gate_clk = NULL;
-	const struct clk_ops *gate_ops = NULL;
+	const struct clk_ops_uboot *gate_ops = NULL;
 	struct clk *div_clk = NULL;
-	const struct clk_ops *div_ops = NULL;
+	const struct clk_ops_uboot *div_ops = NULL;
 	struct stm32mp_rcc_priv *priv = dev_get_priv(dev);
 	const struct clk_stm32_clock_data *data = priv->clock_data;
 	int i, ret;
 
diff --git a/drivers/clk/stm32/clk-stm32-core.h b/drivers/clk/stm32/clk-stm32-core.h
index 3134e33aa6c3..789420d7844c 100644
--- a/drivers/clk/stm32/clk-stm32-core.h
+++ b/drivers/clk/stm32/clk-stm32-core.h
@@ -287,7 +287,7 @@ struct stm32_clk_composite_cfg {
 	}, \
 	.setup		= clk_stm32_register_composite, \
 }
 
-extern const struct clk_ops stm32_clk_ops;
+extern const struct clk_ops_uboot stm32_clk_ops;
 
 ulong clk_stm32_get_rate_by_index(struct udevice *dev, int index);
diff --git a/drivers/clk/stm32/clk-stm32f.c b/drivers/clk/stm32/clk-stm32f.c
index b344437153a6..1cfa511ff088 100644
--- a/drivers/clk/stm32/clk-stm32f.c
+++ b/drivers/clk/stm32/clk-stm32f.c
@@ -716,9 +716,9 @@ static int stm32_clk_of_xlate(struct clk *clk, struct ofnode_phandle_args *args)
 
 	return 0;
 }
 
-static struct clk_ops stm32_clk_ops = {
+static struct clk_ops_uboot stm32_clk_ops = {
 	.of_xlate	= stm32_clk_of_xlate,
 	.enable		= stm32_clk_enable,
 	.get_rate	= stm32_clk_get_rate,
 	.set_rate	= stm32_set_rate,
diff --git a/drivers/clk/stm32/clk-stm32h7.c b/drivers/clk/stm32/clk-stm32h7.c
index df82db69738a..611c7e4fb4af 100644
--- a/drivers/clk/stm32/clk-stm32h7.c
+++ b/drivers/clk/stm32/clk-stm32h7.c
@@ -869,9 +869,9 @@ static int stm32_clk_of_xlate(struct clk *clk,
 
 	return 0;
 }
 
-static struct clk_ops stm32_clk_ops = {
+static struct clk_ops_uboot stm32_clk_ops = {
 	.of_xlate	= stm32_clk_of_xlate,
 	.enable		= stm32_clk_enable,
 	.get_rate	= stm32_clk_get_rate,
 };
diff --git a/drivers/clk/stm32/clk-stm32mp1.c b/drivers/clk/stm32/clk-stm32mp1.c
index 776b02deb4c3..74ce9b15eef6 100644
--- a/drivers/clk/stm32/clk-stm32mp1.c
+++ b/drivers/clk/stm32/clk-stm32mp1.c
@@ -2309,9 +2309,9 @@ static int stm32mp1_clk_probe(struct udevice *dev)
 
 	return result;
 }
 
-static const struct clk_ops stm32mp1_clk_ops = {
+static const struct clk_ops_uboot stm32mp1_clk_ops = {
 	.enable = stm32mp1_clk_enable,
 	.disable = stm32mp1_clk_disable,
 	.get_rate = stm32mp1_clk_get_rate,
 	.set_rate = stm32mp1_clk_set_rate,
diff --git a/drivers/clk/sunxi/clk_sun6i_rtc.c b/drivers/clk/sunxi/clk_sun6i_rtc.c
index 697b187a8235..a60e88500413 100644
--- a/drivers/clk/sunxi/clk_sun6i_rtc.c
+++ b/drivers/clk/sunxi/clk_sun6i_rtc.c
@@ -11,9 +11,9 @@ static int clk_sun6i_rtc_enable(struct clk *clk)
 {
 	return 0;
 }
 
-static const struct clk_ops clk_sun6i_rtc_ops = {
+static const struct clk_ops_uboot clk_sun6i_rtc_ops = {
 	.enable = clk_sun6i_rtc_enable,
 };
 
 static const struct udevice_id sun6i_rtc_ids[] = {
diff --git a/drivers/clk/sunxi/clk_sunxi.c b/drivers/clk/sunxi/clk_sunxi.c
index 046d5d1605a1..6d644d4c2ece 100644
--- a/drivers/clk/sunxi/clk_sunxi.c
+++ b/drivers/clk/sunxi/clk_sunxi.c
@@ -63,9 +63,9 @@ static int sunxi_clk_disable(struct clk *clk)
 {
 	return sunxi_set_gate(clk, false);
 }
 
-static const struct clk_ops sunxi_clk_ops = {
+static const struct clk_ops_uboot sunxi_clk_ops = {
 	.enable = sunxi_clk_enable,
 	.disable = sunxi_clk_disable,
 };
 
diff --git a/drivers/clk/tegra/tegra-car-clk.c b/drivers/clk/tegra/tegra-car-clk.c
index 5309dba07c6b..fd2b9082a96b 100644
--- a/drivers/clk/tegra/tegra-car-clk.c
+++ b/drivers/clk/tegra/tegra-car-clk.c
@@ -99,9 +99,9 @@ static int tegra_car_clk_disable(struct clk *clk)
 
 	return 0;
 }
 
-static struct clk_ops tegra_car_clk_ops = {
+static struct clk_ops_uboot tegra_car_clk_ops = {
 	.request = tegra_car_clk_request,
 	.get_rate = tegra_car_clk_get_rate,
 	.set_rate = tegra_car_clk_set_rate,
 	.enable = tegra_car_clk_enable,
diff --git a/drivers/clk/tegra/tegra186-clk.c b/drivers/clk/tegra/tegra186-clk.c
index 34256188d4e1..90c91096c411 100644
--- a/drivers/clk/tegra/tegra186-clk.c
+++ b/drivers/clk/tegra/tegra186-clk.c
@@ -80,9 +80,9 @@ static int tegra186_clk_disable(struct clk *clk)
 
 	return tegra186_clk_en_dis(clk, CMD_CLK_DISABLE);
 }
 
-static struct clk_ops tegra186_clk_ops = {
+static struct clk_ops_uboot tegra186_clk_ops = {
 	.get_rate = tegra186_clk_get_rate,
 	.set_rate = tegra186_clk_set_rate,
 	.enable = tegra186_clk_enable,
 	.disable = tegra186_clk_disable,
diff --git a/drivers/clk/thead/clk-th1520-ap.c b/drivers/clk/thead/clk-th1520-ap.c
index 39d598d83739..697a561f8030 100644
--- a/drivers/clk/thead/clk-th1520-ap.c
+++ b/drivers/clk/thead/clk-th1520-ap.c
@@ -223,9 +223,9 @@ static int ccu_div_enable(struct clk *clk)
 
 	return ccu_enable_helper(&cd->common, cd->enable);
 }
 
-static const struct clk_ops ccu_div_ops = {
+static const struct clk_ops_uboot ccu_div_ops = {
 	.disable	= ccu_div_disable,
 	.enable		= ccu_div_enable,
 	.set_parent	= ccu_div_set_parent,
 	.get_rate	= ccu_div_get_rate,
@@ -294,9 +294,9 @@ static unsigned long ccu_pll_get_rate(struct clk *clk)
 
 	return rate;
 }
 
-static const struct clk_ops clk_pll_ops = {
+static const struct clk_ops_uboot clk_pll_ops = {
 	.get_rate	= ccu_pll_get_rate,
 };
 
 U_BOOT_DRIVER(th1520_clk_pll) = {
@@ -1017,9 +1017,9 @@ static int th1520_clk_set_parent(struct clk *clk, struct clk *parent)
 
 	return clk_set_parent(c, p);
 }
 
-static const struct clk_ops th1520_clk_ops = {
+static const struct clk_ops_uboot th1520_clk_ops = {
 	.enable		= th1520_clk_enable,
 	.disable	= th1520_clk_disable,
 	.get_rate	= th1520_clk_get_rate,
 	.set_rate	= th1520_clk_set_rate,
diff --git a/drivers/clk/ti/clk-am3-dpll-x2.c b/drivers/clk/ti/clk-am3-dpll-x2.c
index 1b0b9818cdd4..cd864c47f004 100644
--- a/drivers/clk/ti/clk-am3-dpll-x2.c
+++ b/drivers/clk/ti/clk-am3-dpll-x2.c
@@ -29,9 +29,9 @@ static ulong clk_ti_am3_dpll_x2_get_rate(struct clk *clk)
 	dev_dbg(clk->dev, "rate=%ld\n", rate);
 	return rate;
 }
 
-const struct clk_ops clk_ti_am3_dpll_x2_ops = {
+const struct clk_ops_uboot clk_ti_am3_dpll_x2_ops = {
 	.get_rate = clk_ti_am3_dpll_x2_get_rate,
 };
 
 static int clk_ti_am3_dpll_x2_remove(struct udevice *dev)
diff --git a/drivers/clk/ti/clk-am3-dpll.c b/drivers/clk/ti/clk-am3-dpll.c
index 262f30558b3b..df90d157bb07 100644
--- a/drivers/clk/ti/clk-am3-dpll.c
+++ b/drivers/clk/ti/clk-am3-dpll.c
@@ -274,9 +274,9 @@ static ulong clk_ti_am3_dpll_get_rate(struct clk *clk)
 	dev_dbg(clk->dev, "rate=%lld\n", rate);
 	return rate;
 }
 
-const struct clk_ops clk_ti_am3_dpll_ops = {
+const struct clk_ops_uboot clk_ti_am3_dpll_ops = {
 	.round_rate = clk_ti_am3_dpll_round_rate,
 	.get_rate = clk_ti_am3_dpll_get_rate,
 	.set_rate = clk_ti_am3_dpll_set_rate,
 };
diff --git a/drivers/clk/ti/clk-ctrl.c b/drivers/clk/ti/clk-ctrl.c
index e35642779821..a297b5902d3b 100644
--- a/drivers/clk/ti/clk-ctrl.c
+++ b/drivers/clk/ti/clk-ctrl.c
@@ -186,9 +186,9 @@ static int clk_ti_ctrl_of_to_plat(struct udevice *dev)
 
 	return 0;
 }
 
-static struct clk_ops clk_ti_ctrl_ops = {
+static struct clk_ops_uboot clk_ti_ctrl_ops = {
 	.of_xlate = clk_ti_ctrl_of_xlate,
 	.enable = clk_ti_ctrl_enable,
 	.disable = clk_ti_ctrl_disable,
 	.get_rate = clk_ti_ctrl_get_rate,
diff --git a/drivers/clk/ti/clk-divider.c b/drivers/clk/ti/clk-divider.c
index aeb5655fd9f8..4d216dded96b 100644
--- a/drivers/clk/ti/clk-divider.c
+++ b/drivers/clk/ti/clk-divider.c
@@ -242,9 +242,9 @@ static int clk_ti_divider_request(struct clk *clk)
 	clk->flags = priv->flags;
 	return 0;
 }
 
-const struct clk_ops clk_ti_divider_ops = {
+const struct clk_ops_uboot clk_ti_divider_ops = {
 	.request = clk_ti_divider_request,
 	.round_rate = clk_ti_divider_round_rate,
 	.get_rate = clk_ti_divider_get_rate,
 	.set_rate = clk_ti_divider_set_rate
diff --git a/drivers/clk/ti/clk-gate.c b/drivers/clk/ti/clk-gate.c
index 873ceb8a2ab7..fb0ccf480dee 100644
--- a/drivers/clk/ti/clk-gate.c
+++ b/drivers/clk/ti/clk-gate.c
@@ -72,9 +72,9 @@ static int clk_ti_gate_of_to_plat(struct udevice *dev)
 	priv->invert_enable = dev_read_bool(dev, "ti,set-bit-to-disable");
 	return 0;
 }
 
-static struct clk_ops clk_ti_gate_ops = {
+static struct clk_ops_uboot clk_ti_gate_ops = {
 	.enable = clk_ti_gate_enable,
 	.disable = clk_ti_gate_disable,
 };
 
diff --git a/drivers/clk/ti/clk-k3-pll.c b/drivers/clk/ti/clk-k3-pll.c
index 3b1594acbd50..b47f7cd3a19e 100644
--- a/drivers/clk/ti/clk-k3-pll.c
+++ b/drivers/clk/ti/clk-k3-pll.c
@@ -498,9 +498,9 @@ static long ti_pll_clk_set_rate(struct clk *clk, ulong rate)
 }
 
 
 
-static const struct clk_ops ti_pll_clk_ops = {
+static const struct clk_ops_uboot ti_pll_clk_ops = {
 	.get_rate = ti_pll_clk_get_rate,
 	.set_rate = ti_pll_clk_set_rate,
 	.enable = ti_pll_clk_enable,
 	.disable = ti_pll_clk_disable,
diff --git a/drivers/clk/ti/clk-k3.c b/drivers/clk/ti/clk-k3.c
index a1f04b74aca4..f2afc7e7ec91 100644
--- a/drivers/clk/ti/clk-k3.c
+++ b/drivers/clk/ti/clk-k3.c
@@ -263,9 +263,9 @@ static long ti_clk_set_rate(struct clk *clk, ulong rate)
 	struct ti_clk_data *data = dev_get_priv(clk->dev);
 	struct clk *clkp = data->map[clk->id].clk;
 	int div = 1;
 	ulong child_rate;
-	const struct clk_ops *ops;
+	const struct clk_ops_uboot *ops;
 	ulong new_rate, rem;
 	ulong diff, new_diff;
 	int freq_scale_up = rate >= ti_clk_get_rate(clk) ? 1 : 0;
 
@@ -404,9 +404,9 @@ static const struct udevice_id ti_clk_of_match[] = {
 	{ .compatible = "ti,k2g-sci-clk" },
 	{ /* sentinel */ },
 };
 
-static const struct clk_ops ti_clk_ops = {
+static const struct clk_ops_uboot ti_clk_ops = {
 	.of_xlate = ti_clk_of_xlate,
 	.set_rate = ti_clk_set_rate,
 	.get_rate = ti_clk_get_rate,
 	.enable = ti_clk_enable,
diff --git a/drivers/clk/ti/clk-mux.c b/drivers/clk/ti/clk-mux.c
index 45ba97485911..1b29f2149b76 100644
--- a/drivers/clk/ti/clk-mux.c
+++ b/drivers/clk/ti/clk-mux.c
@@ -170,9 +170,9 @@ static int clk_ti_mux_request(struct clk *clk)
 
 	return clk_ti_mux_set_parent(clk, parent);
 }
 
-static struct clk_ops clk_ti_mux_ops = {
+static struct clk_ops_uboot clk_ti_mux_ops = {
 	.request = clk_ti_mux_request,
 	.round_rate = clk_ti_mux_round_rate,
 	.get_rate = clk_ti_mux_get_rate,
 	.set_rate = clk_ti_mux_set_rate,
diff --git a/drivers/clk/ti/clk-sci.c b/drivers/clk/ti/clk-sci.c
index e8844aef662c..08637c136ec5 100644
--- a/drivers/clk/ti/clk-sci.c
+++ b/drivers/clk/ti/clk-sci.c
@@ -195,9 +195,9 @@ static const struct udevice_id ti_sci_clk_of_match[] = {
 	{ .compatible = "ti,k2g-sci-clk" },
 	{ /* sentinel */ },
 };
 
-static struct clk_ops ti_sci_clk_ops = {
+static struct clk_ops_uboot ti_sci_clk_ops = {
 	.of_xlate = ti_sci_clk_of_xlate,
 	.get_rate = ti_sci_clk_get_rate,
 	.set_rate = ti_sci_clk_set_rate,
 	.set_parent = ti_sci_clk_set_parent,
diff --git a/drivers/clk/uccf/clk-composite.c b/drivers/clk/uccf/clk-composite.c
index 946e2a30579f..a77646d4f3f3 100644
--- a/drivers/clk/uccf/clk-composite.c
+++ b/drivers/clk/uccf/clk-composite.c
@@ -35,9 +35,9 @@ static u8 clk_composite_get_parent(struct clk *clk)
 static int clk_composite_set_parent(struct clk *clk, struct clk *parent)
 {
 	struct clk_composite *composite = to_clk_composite(clk_dev_binded(clk) ?
 		(struct clk *)dev_get_clk_ptr(clk->dev) : clk);
-	const struct clk_ops *mux_ops = composite->mux_ops;
+	const struct clk_ops_uboot *mux_ops = composite->mux_ops;
 	struct clk *mux = composite->mux;
 
 	if (!mux || !mux_ops)
 		return -ENOSYS;
@@ -48,9 +48,9 @@ static int clk_composite_set_parent(struct clk *clk, struct clk *parent)
 static unsigned long clk_composite_recalc_rate(struct clk *clk)
 {
 	struct clk_composite *composite = to_clk_composite(clk_dev_binded(clk) ?
 		(struct clk *)dev_get_clk_ptr(clk->dev) : clk);
-	const struct clk_ops *rate_ops = composite->rate_ops;
+	const struct clk_ops_uboot *rate_ops = composite->rate_ops;
 	struct clk *rate = composite->rate;
 
 	if (rate && rate_ops)
 		return rate_ops->get_rate(rate);
@@ -61,9 +61,9 @@ static unsigned long clk_composite_recalc_rate(struct clk *clk)
 static long clk_composite_set_rate(struct clk *clk, unsigned long rate)
 {
 	struct clk_composite *composite = to_clk_composite(clk_dev_binded(clk) ?
 		(struct clk *)dev_get_clk_ptr(clk->dev) : clk);
-	const struct clk_ops *rate_ops = composite->rate_ops;
+	const struct clk_ops_uboot *rate_ops = composite->rate_ops;
 	struct clk *clk_rate = composite->rate;
 
 	if (rate && rate_ops && rate_ops->set_rate)
 		return rate_ops->set_rate(clk_rate, rate);
@@ -74,9 +74,9 @@ static long clk_composite_set_rate(struct clk *clk, unsigned long rate)
 static int clk_composite_enable(struct clk *clk)
 {
 	struct clk_composite *composite = to_clk_composite(clk_dev_binded(clk) ?
 		(struct clk *)dev_get_clk_ptr(clk->dev) : clk);
-	const struct clk_ops *gate_ops = composite->gate_ops;
+	const struct clk_ops_uboot *gate_ops = composite->gate_ops;
 	struct clk *gate = composite->gate;
 
 	if (gate && gate_ops)
 		return gate_ops->enable(gate);
@@ -87,9 +87,9 @@ static int clk_composite_enable(struct clk *clk)
 static int clk_composite_disable(struct clk *clk)
 {
 	struct clk_composite *composite = to_clk_composite(clk_dev_binded(clk) ?
 		(struct clk *)dev_get_clk_ptr(clk->dev) : clk);
-	const struct clk_ops *gate_ops = composite->gate_ops;
+	const struct clk_ops_uboot *gate_ops = composite->gate_ops;
 	struct clk *gate = composite->gate;
 
 	if (gate && gate_ops)
 		return gate_ops->disable(gate);
@@ -99,13 +99,13 @@ static int clk_composite_disable(struct clk *clk)
 
 struct clk *clk_register_composite(struct udevice *dev, const char *name,
 				   const char * const *parent_names,
 				   int num_parents, struct clk *mux,
-				   const struct clk_ops *mux_ops,
+				   const struct clk_ops_uboot *mux_ops,
 				   struct clk *rate,
-				   const struct clk_ops *rate_ops,
+				   const struct clk_ops_uboot *rate_ops,
 				   struct clk *gate,
-				   const struct clk_ops *gate_ops,
+				   const struct clk_ops_uboot *gate_ops,
 				   unsigned long flags)
 {
 	struct clk *clk;
 	struct clk_composite *composite;
@@ -170,9 +170,9 @@ err:
 	kfree(composite);
 	return clk;
 }
 
-static const struct clk_ops clk_composite_ops = {
+static const struct clk_ops_uboot clk_composite_ops = {
 	.set_parent = clk_composite_set_parent,
 	.get_rate = clk_composite_recalc_rate,
 	.set_rate = clk_composite_set_rate,
 	.enable = clk_composite_enable,
diff --git a/drivers/clk/uccf/clk-divider.c b/drivers/clk/uccf/clk-divider.c
index 57c62ea9b141..777102e388db 100644
--- a/drivers/clk/uccf/clk-divider.c
+++ b/drivers/clk/uccf/clk-divider.c
@@ -177,9 +177,9 @@ static long clk_divider_set_rate(struct clk *clk, unsigned long rate)
 
 	return clk_get_rate(clk);
 }
 
-const struct clk_ops clk_divider_ops = {
+const struct clk_ops_uboot clk_divider_ops = {
 	.get_rate = clk_divider_recalc_rate,
 	.set_rate = clk_divider_set_rate,
 };
 
diff --git a/drivers/clk/uccf/clk-fixed-factor.c b/drivers/clk/uccf/clk-fixed-factor.c
index 4eb8be728e65..0fdfcdf2f90a 100644
--- a/drivers/clk/uccf/clk-fixed-factor.c
+++ b/drivers/clk/uccf/clk-fixed-factor.c
@@ -32,9 +32,9 @@ static ulong clk_factor_recalc_rate(struct clk *clk)
 	do_div(rate, fix->div);
 	return (ulong)rate;
 }
 
-const struct clk_ops ccf_clk_fixed_factor_ops = {
+const struct clk_ops_uboot ccf_clk_fixed_factor_ops = {
 	.get_rate = clk_factor_recalc_rate,
 };
 
 struct clk *clk_hw_register_fixed_factor(struct udevice *dev,
diff --git a/drivers/clk/uccf/clk-gate.c b/drivers/clk/uccf/clk-gate.c
index 256ff1089917..e5883aec2474 100644
--- a/drivers/clk/uccf/clk-gate.c
+++ b/drivers/clk/uccf/clk-gate.c
@@ -110,9 +110,9 @@ int clk_gate_is_enabled(struct clk *clk)
 
 	return reg ? 1 : 0;
 }
 
-const struct clk_ops clk_gate_ops = {
+const struct clk_ops_uboot clk_gate_ops = {
 	.enable = clk_gate_enable,
 	.disable = clk_gate_disable,
 	.get_rate = clk_generic_get_rate,
 };
diff --git a/drivers/clk/uccf/clk-mux.c b/drivers/clk/uccf/clk-mux.c
index d7411f8f2822..06836369be1d 100644
--- a/drivers/clk/uccf/clk-mux.c
+++ b/drivers/clk/uccf/clk-mux.c
@@ -158,9 +158,9 @@ static int clk_mux_set_parent(struct clk *clk, struct clk *parent)
 
 	return 0;
 }
 
-const struct clk_ops clk_mux_ops = {
+const struct clk_ops_uboot clk_mux_ops = {
 	.get_rate = clk_generic_get_rate,
 	.set_parent = clk_mux_set_parent,
 };
 
diff --git a/drivers/clk/uccf/clk.c b/drivers/clk/uccf/clk.c
index 6dd6f49af02e..ee410db76932 100644
--- a/drivers/clk/uccf/clk.c
+++ b/drivers/clk/uccf/clk.c
@@ -132,9 +132,9 @@ int ccf_clk_disable(struct clk *clk)
 {
 	return ccf_clk_endisable(clk, false);
 }
 
-const struct clk_ops ccf_clk_ops = {
+const struct clk_ops_uboot ccf_clk_ops = {
 	.set_rate = ccf_clk_set_rate,
 	.get_rate = ccf_clk_get_rate,
 	.set_parent = ccf_clk_set_parent,
 	.enable = ccf_clk_enable,
diff --git a/drivers/clk/uccf/clk_sandbox_uccf.c b/drivers/clk/uccf/clk_sandbox_uccf.c
index 9c74ed940acd..9c7dc5007134 100644
--- a/drivers/clk/uccf/clk_sandbox_uccf.c
+++ b/drivers/clk/uccf/clk_sandbox_uccf.c
@@ -46,9 +46,9 @@ static ulong clk_pllv3_get_rate(struct clk *clk)
 
 	return parent_rate * 24;
 }
 
-static const struct clk_ops clk_pllv3_generic_ops = {
+static const struct clk_ops_uboot clk_pllv3_generic_ops = {
 	.get_rate       = clk_pllv3_get_rate,
 };
 
 struct clk *sandbox_clk_pllv3(enum sandbox_pllv3_type type, const char *name,
@@ -106,9 +106,9 @@ static int clk_gate2_disable(struct clk *clk)
 	gate->state = 0;
 	return 0;
 }
 
-static const struct clk_ops clk_gate2_ops = {
+static const struct clk_ops_uboot clk_gate2_ops = {
 	.enable = clk_gate2_enable,
 	.disable = clk_gate2_disable,
 	.get_rate = clk_generic_get_rate,
 };
@@ -160,9 +160,9 @@ static unsigned long sandbox_clk_composite_divider_recalc_rate(struct clk *clk)
 	return divider_recalc_rate(clk, parent_rate, val, divider->table,
 				   divider->flags, divider->width);
 }
 
-static const struct clk_ops sandbox_clk_composite_divider_ops = {
+static const struct clk_ops_uboot sandbox_clk_composite_divider_ops = {
 	.get_rate = sandbox_clk_composite_divider_recalc_rate,
 };
 
 struct clk *sandbox_clk_composite(const char *name,
diff --git a/drivers/clk/uniphier/clk-uniphier-core.c b/drivers/clk/uniphier/clk-uniphier-core.c
index 363b17656c68..3f4a4cd75667 100644
--- a/drivers/clk/uniphier/clk-uniphier-core.c
+++ b/drivers/clk/uniphier/clk-uniphier-core.c
@@ -240,9 +240,9 @@ static long uniphier_clk_set_rate(struct clk *clk, ulong rate)
 
 	return __uniphier_clk_set_rate(priv, data, rate, true);
 }
 
-static const struct clk_ops uniphier_clk_ops = {
+static const struct clk_ops_uboot uniphier_clk_ops = {
 	.enable = uniphier_clk_enable,
 	.get_rate = uniphier_clk_get_rate,
 	.set_rate = uniphier_clk_set_rate,
 };
diff --git a/drivers/phy/cadence/phy-cadence-sierra.c b/drivers/phy/cadence/phy-cadence-sierra.c
index 9f8a6d8d43d0..214f6662d54e 100644
--- a/drivers/phy/cadence/phy-cadence-sierra.c
+++ b/drivers/phy/cadence/phy-cadence-sierra.c
@@ -554,9 +554,9 @@ static int cdns_sierra_pll_mux_set_parent(struct clk *clk, struct clk *parent)
 
 	return ret;
 }
 
-static const struct clk_ops cdns_sierra_pll_mux_ops = {
+static const struct clk_ops_uboot cdns_sierra_pll_mux_ops = {
 	.set_parent = cdns_sierra_pll_mux_set_parent,
 };
 
 static int cdns_sierra_pll_mux_probe(struct udevice *dev)
diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index c903fcdb3317..4d23c13af2ab 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -668,9 +668,9 @@ static int cdns_torrent_derived_refclk_disable(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops cdns_torrent_derived_refclk_ops = {
+static const struct clk_ops_uboot cdns_torrent_derived_refclk_ops = {
 	.of_xlate = cdns_torrent_derived_refclk_of_xlate,
 	.enable = cdns_torrent_derived_refclk_enable,
 	.disable = cdns_torrent_derived_refclk_disable,
 };
diff --git a/drivers/phy/mediatek/phy-mtk-hdmi.h b/drivers/phy/mediatek/phy-mtk-hdmi.h
index f5ebf33b5b4b..15fb98df3cda 100644
--- a/drivers/phy/mediatek/phy-mtk-hdmi.h
+++ b/drivers/phy/mediatek/phy-mtk-hdmi.h
@@ -14,9 +14,9 @@
 struct mtk_hdmi_phy;
 
 /*
  * The Linux driver models the HDMI PLL as a clock provider (struct clk_hw /
- * struct clk_ops) and the 5V output as a regulator. U-Boot has no consumer for
+ * struct clk_ops_uboot) and the 5V output as a regulator. U-Boot has no consumer for
  * either, so the PLL clk_ops are folded into the callbacks below (keeping the
  * kernel prepare/unprepare/set_rate/determine_rate naming) and the 5V control
  * is exposed as power_control(), driven directly from the PHY power ops.
  */
diff --git a/drivers/phy/mediatek/phy-mtk-mipi-dsi.h b/drivers/phy/mediatek/phy-mtk-mipi-dsi.h
index 96a93e5ba5f2..e814cef23f85 100644
--- a/drivers/phy/mediatek/phy-mtk-mipi-dsi.h
+++ b/drivers/phy/mediatek/phy-mtk-mipi-dsi.h
@@ -16,9 +16,9 @@ struct mtk_mipi_tx;
 struct udevice;
 
 /*
  * The Linux driver models the MIPI TX PLL as a clock provider (struct clk_hw /
- * struct clk_ops) fed to the DSI host as its "hs" clock. U-Boot has no consumer
+ * struct clk_ops_uboot) fed to the DSI host as its "hs" clock. U-Boot has no consumer
  * for that clock, so the PLL clk_ops are folded into the callbacks below
  * (keeping the kernel determine_rate/enable/disable naming) and are driven
  * directly from the PHY ops.
  */
diff --git a/drivers/phy/phy-stm32-usbphyc.c b/drivers/phy/phy-stm32-usbphyc.c
index fcf8617ee9b3..d511b7c4285d 100644
--- a/drivers/phy/phy-stm32-usbphyc.c
+++ b/drivers/phy/phy-stm32-usbphyc.c
@@ -683,9 +683,9 @@ static int stm32_usbphyc_clk48_disable(struct clk *clk)
 
 	return 0;
 }
 
-const struct clk_ops usbphyc_clk48_ops = {
+const struct clk_ops_uboot usbphyc_clk48_ops = {
 	.get_rate = stm32_usbphyc_clk48_get_rate,
 	.enable = stm32_usbphyc_clk48_enable,
 	.disable = stm32_usbphyc_clk48_disable,
 };
diff --git a/drivers/phy/phy-ti-am654.c b/drivers/phy/phy-ti-am654.c
index c3d9972397aa..98362c59ac59 100644
--- a/drivers/phy/phy-ti-am654.c
+++ b/drivers/phy/phy-ti-am654.c
@@ -176,9 +176,9 @@ static int serdes_am654_mux_clk_set_parent(struct clk *clk, struct clk *parent)
 
 	return 0;
 }
 
-static struct clk_ops serdes_am654_mux_clk_ops = {
+static struct clk_ops_uboot serdes_am654_mux_clk_ops = {
 	.set_parent = serdes_am654_mux_clk_set_parent,
 };
 
 U_BOOT_DRIVER(serdes_am654_mux_clk) = {
diff --git a/drivers/phy/rockchip/phy-rockchip-inno-usb2.c b/drivers/phy/rockchip/phy-rockchip-inno-usb2.c
index f80b2789333d..cfbd6bc36afc 100644
--- a/drivers/phy/rockchip/phy-rockchip-inno-usb2.c
+++ b/drivers/phy/rockchip/phy-rockchip-inno-usb2.c
@@ -246,9 +246,9 @@ int rockchip_usb2phy_clk_disable(struct clk *clk)
 
 	return 0;
 }
 
-static struct clk_ops rockchip_usb2phy_clk_ops = {
+static struct clk_ops_uboot rockchip_usb2phy_clk_ops = {
 	.enable = rockchip_usb2phy_clk_enable,
 	.disable = rockchip_usb2phy_clk_disable,
 	.round_rate = rockchip_usb2phy_clk_round_rate
 };
diff --git a/drivers/phy/ti/phy-j721e-wiz.c b/drivers/phy/ti/phy-j721e-wiz.c
index c3f6c0bc8b65..40fe9278ea37 100644
--- a/drivers/phy/ti/phy-j721e-wiz.c
+++ b/drivers/phy/ti/phy-j721e-wiz.c
@@ -400,9 +400,9 @@ static long wiz_div_clk_set_rate(struct clk *clk, ulong rate)
 
 	return parent_rate >> div;
 }
 
-const struct clk_ops wiz_div_clk_ops = {
+const struct clk_ops_uboot wiz_div_clk_ops = {
 	.get_rate = wiz_div_clk_get_rate,
 	.set_rate = wiz_div_clk_set_rate,
 };
 
@@ -459,9 +459,9 @@ static int wiz_clk_xlate(struct clk *clk, struct ofnode_phandle_args *args)
 
 	return 0;
 }
 
-static const struct clk_ops wiz_clk_mux_ops = {
+static const struct clk_ops_uboot wiz_clk_mux_ops = {
 	.set_parent = wiz_clk_mux_set_parent,
 	.of_xlate = wiz_clk_xlate,
 };
 
@@ -566,9 +566,9 @@ static int wiz_phy_en_refclk_disable(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops wiz_clk_ops = {
+static const struct clk_ops_uboot wiz_clk_ops = {
 	.set_parent = wiz_clk_set_parent,
 	.of_xlate = wiz_clk_of_xlate,
 	.enable = wiz_phy_en_refclk_enable,
 	.disable = wiz_phy_en_refclk_disable,
diff --git a/drivers/power/domain/imx8mp-hsiomix.c b/drivers/power/domain/imx8mp-hsiomix.c
index 1ca43880ef56..145e98d122e7 100644
--- a/drivers/power/domain/imx8mp-hsiomix.c
+++ b/drivers/power/domain/imx8mp-hsiomix.c
@@ -173,9 +173,9 @@ static int hsio_pll_clk_disable(struct clk *clk)
 
 	return 0;
 }
 
-static const struct clk_ops hsio_pll_clk_ops = {
+static const struct clk_ops_uboot hsio_pll_clk_ops = {
 	.enable = hsio_pll_clk_enable,
 	.disable = hsio_pll_clk_disable,
 };
 
diff --git a/include/clk-uclass.h b/include/clk-uclass.h
index 4d0f40ab7de5..6acd8e5e6b15 100644
--- a/include/clk-uclass.h
+++ b/include/clk-uclass.h
@@ -14,9 +14,9 @@
 
 struct ofnode_phandle_args;
 
 /**
- * struct clk_ops - The functions that a clock driver must implement.
+ * struct clk_ops_uboot - The functions that a clock driver must implement.
  * @of_xlate: Translate a client's device-tree (OF) clock specifier.
  * @request: Request a translated clock.
  * @round_rate: Adjust a rate to the exact rate a clock can provide.
  * @get_rate: Get current clock rate.
@@ -27,9 +27,9 @@ struct ofnode_phandle_args;
  * @dump: Print clock information.
  *
  * The individual methods are described more fully below.
  */
-struct clk_ops {
+struct clk_ops_uboot {
 	int (*of_xlate)(struct clk *clock,
 			struct ofnode_phandle_args *args);
 	int (*request)(struct clk *clock);
 	ulong (*round_rate)(struct clk *clk, ulong rate);
diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
index 8d9972421e90..c3026124bc37 100644
--- a/include/linux/clk-provider.h
+++ b/include/linux/clk-provider.h
@@ -78,9 +78,9 @@ struct clk_mux {
 
 };
 
 #define to_clk_mux(_clk) container_of(_clk, struct clk_mux, clk)
-extern const struct clk_ops clk_mux_ops;
+extern const struct clk_ops_uboot clk_mux_ops;
 u8 clk_mux_get_parent(struct clk *clk);
 int clk_mux_fetch_parent_index(struct clk *clk, struct clk *parent);
 
 /**
@@ -110,9 +110,9 @@ struct clk_gate {
 
 #define CLK_GATE_SET_TO_DISABLE		BIT(0)
 #define CLK_GATE_HIWORD_MASK		BIT(1)
 
-extern const struct clk_ops clk_gate_ops;
+extern const struct clk_ops_uboot clk_gate_ops;
 struct clk *clk_register_gate(struct udevice *dev, const char *name,
 			      const char *parent_name, unsigned long flags,
 			      void __iomem *reg, u8 bit_idx,
 			      u8 clk_gate_flags, spinlock_t *lock);
@@ -143,9 +143,9 @@ struct clk_divider {
 #define CLK_DIVIDER_HIWORD_MASK		BIT(3)
 #define CLK_DIVIDER_ROUND_CLOSEST	BIT(4)
 #define CLK_DIVIDER_READ_ONLY		BIT(5)
 #define CLK_DIVIDER_MAX_AT_ZERO		BIT(6)
-extern const struct clk_ops clk_divider_ops;
+extern const struct clk_ops_uboot clk_divider_ops;
 
 /**
  * clk_divider_get_table_div() - convert the register value to the divider
  *
@@ -199,9 +199,9 @@ struct clk_fixed_factor {
 	unsigned int	mult;
 	unsigned int	div;
 };
 
-extern const struct clk_ops clk_fixed_rate_ops;
+extern const struct clk_ops_uboot clk_fixed_rate_ops;
 
 #define to_clk_fixed_factor(_clk) container_of(_clk, struct clk_fixed_factor,\
 					       clk)
 
@@ -216,28 +216,28 @@ void clk_fixed_rate_ofdata_to_plat_(struct udevice *dev,
 				    struct clk_fixed_rate *plat);
 
 struct clk_composite {
 	struct clk	clk;
-	struct clk_ops	ops;
+	struct clk_ops_uboot	ops;
 
 	struct clk	*mux;
 	struct clk	*rate;
 	struct clk	*gate;
 
-	const struct clk_ops	*mux_ops;
-	const struct clk_ops	*rate_ops;
-	const struct clk_ops	*gate_ops;
+	const struct clk_ops_uboot	*mux_ops;
+	const struct clk_ops_uboot	*rate_ops;
+	const struct clk_ops_uboot	*gate_ops;
 
 	struct udevice *dev;
 };
 
 #define to_clk_composite(_clk) container_of(_clk, struct clk_composite, clk)
 
 struct clk *clk_register_composite(struct udevice *dev, const char *name,
 		const char * const *parent_names, int num_parents,
-		struct clk *mux_clk, const struct clk_ops *mux_ops,
-		struct clk *rate_clk, const struct clk_ops *rate_ops,
-		struct clk *gate_clk, const struct clk_ops *gate_ops,
+		struct clk *mux_clk, const struct clk_ops_uboot *mux_ops,
+		struct clk *rate_clk, const struct clk_ops_uboot *rate_ops,
+		struct clk *gate_clk, const struct clk_ops_uboot *gate_ops,
 		unsigned long flags);
 
 int clk_register(struct clk *clk, const char *drv_name, const char *name,
 		 const char *parent_name);
@@ -274,7 +274,7 @@ ulong ccf_clk_get_rate(struct clk *clk);
 long ccf_clk_set_rate(struct clk *clk, unsigned long rate);
 int ccf_clk_set_parent(struct clk *clk, struct clk *parent);
 int ccf_clk_enable(struct clk *clk);
 int ccf_clk_disable(struct clk *clk);
-extern const struct clk_ops ccf_clk_ops;
+extern const struct clk_ops_uboot ccf_clk_ops;
 
 #endif /* __LINUX_CLK_PROVIDER_H */

-- 
2.56.1

