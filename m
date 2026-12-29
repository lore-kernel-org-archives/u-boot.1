Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4E3606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cCCIGlfi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmXrUCup
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C8F580DD1;
	Tue, 29 Dec 2026 14:25:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b2fAE8nyoqf6; Tue, 29 Dec 2026 14:25:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2425880D07
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554328;
	b=QWFaTkDW+rjZCCf+OpGhxHGZ+eOGlQQMTyYhzsqFP217eUUH/FKNZIuSv4O29L8vAMKO
	 KEax2dpGh9zSpKdu0yXlLNhbQjpVRzUWGVT9KHybW1GjY4Bh/xiuZcguKx2/K4nwFwsQ8
	 fRMFe0CbjZhrGDP6y9JObEG+q8hUM9YBp5tuBsG8s9mlhdv1pu6S7tGAgQy9NBEFoMv8O
	 apBzMvvRRblS63YB4CEiNcc5rzdOHO0B2CQ8Cv0ukisRgjZ2vUSC8fT3u/Zuo8QWoAEWb
	 GbAWOMmyZsLs/owJyTj9ad/GUzpJIbOdMWgXU6M+kFaf4JZtcyl087s1YS2x67m0Drg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554328;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OtbwsdTFwbodVsimgV1I53biVMbLao3u+QwwtagckfM=;
	b=K2Z8ULtFU3N9xolXg9YjzVTbD8DBL75toXIOkRUO2IvlLfTT6CNovYqiU4FOoad4HDvm
	 LRQe9wnMsJ93Fmw+9g/f4bPKB4jWvxs4HnwRu/K2OMoP/Rn8eJH+G2/TLk2i3Or6jnZVa
	 fk3gL2KaR2dCxPZ455flAcp+eTnb6qqPdRzjK+3l5RZw+U59ZfKKaN3dyWRR2225Ywhat
	 /2nd2lvsZgIyO7HmGcFwmU45YgXLV4IiZ/D61sqNb3qFBGEqeFgCAqEFNygm6JYbuB2kQ
	 ZTLGyeVbTUnWxEKUY3O5FO5q0Vs73sTaI1ESsKvSe7TPAlbyWSszYtkncd4Pwg4xhrw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554328;
	bh=OtbwsdTFwbodVsimgV1I53biVMbLao3u+QwwtagckfM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cCCIGlfikm7PnRkhmrNGOkwPvdTM0rgoslaX96R8AF15mbcoP2LT1FHxUhS1VhBeI
	 yReN6hbJWoumup3ETuDBKkG2s1nEhqauLM6QZZ1QK+w0RATTPONIoOaGLPK/9d5JYw
	 eBZ1EWbFf24AynvdxpBmU/iFbuK3xS0tx9xgcbmSK420+OXo5EVZf9hoTFKx1VWhk2
	 NY+WsBIhZAM3zZoTFrgVn71ZpRXSztOwrcOl5rWecq6Xb3FeXlIJs3iHB+KrN6Dmtt
	 zY5Cos9FL5fTjwlz8ZELXIsDzJHRqAUEDfXmzYQ8V5LSnmFIhda2B1XoUD0jmapLv2
	 8T6oYUZaXJBLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2425880D07;
	Tue, 29 Dec 2026 14:25:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id ABE031A6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:47:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9256960697
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:47:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WnFFDycY_nfP for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 09:47:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B7F916068F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:30::a"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a00:1450:4864:30::a;
 helo=mail-wr2-x0a.google.com; envelope-from=alex092lap@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=kmXrUCup
Received: from mail-wr2-x0a.google.com (mail-wr2-x0a.google.com
 [IPv6:2a00:1450:4864:30::a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B7F916068F
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:47:33 +0000 (UTC)
Received: by mail-wr2-x0a.google.com with SMTP id
 ffacd0b85a97d-4f091697ed6so1064333f8f.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 01:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798537651; x=1799142451;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OtbwsdTFwbodVsimgV1I53biVMbLao3u+QwwtagckfM=;
 b=kmXrUCupFi4x2V+/lp19fRvNKhd+gCPFMGUcYEKRvT2xw+rlYK1oO5s2ruI0Law/Ir
 U+wCqUhyi3OmfSuzQij6neE7uCfvAMNuK8Uo/TObdEGIhkP8+wJzimYYgFIVon1N2oty
 asynaiEFOch3Lrz24raXKKdK/dpOO3W2XWUurHhUKI68vcIKUhPLbzkNdS63b0vJ/A57
 4jxoZcc1fRFRNEjWC/jUlpYb4jQQxcwOw/HgOszP8GERpjC8KoLGdwNWpH6HCDkdsBdQ
 6DK2PodMLABG7n6UhBsL9OVapdscQD5yOD/1krUtKTf6HJ2QK9vR70qp5Rt7nksS/Myy
 fC1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798537651; x=1799142451;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OtbwsdTFwbodVsimgV1I53biVMbLao3u+QwwtagckfM=;
 b=XJu2BLNNGHJC/CsD004MaB7CtJqcx1bO1m2kZcHxX2X/t9hOM0/mTVfDKl+Sb0euvq
 v7zVSuO1Y9lyyntYmchrwGoWc9wem1w70rAIg4PMdhvXnfo/m+lu3LUMBdstPOY9UQ7A
 ZaLmpl3RZkvsM0HMIr5mNsncT8IJ2wxpi/gU5zrqLOdO+Mq6jeKy9JCovq6beuqbajK6
 aJnxJtD8IcsRK5yfR1H3/x+iG/fovEhUXEqxBTNPsih0wd7vXHgHO57r9Le+R1rii6rk
 QVLjF0V6PHGFZeD5V03ouqZv1E3ymOCVQvScQp8HbNWC2stL85fg8KX1j+iywbsdCxjT
 VuLA==
X-Forwarded-Encrypted: i=1;
 AL+hErESvvu5+hLmpdzDj2ZuwI+GFVsPkDa0Rrlxw2poS6PxfOWlhjmQj/V7No2HLXrR4CBLYS7XtCo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHUxpw8cgT6qvbobplFwd8Zj5q5JhlvQHtlBxvi/83sU70VD+di
 KXFHwh+cwimNhmy3HJL4dxeoOPZrFfwTKLN1YDwaYYznt1R3ZM8GYOT0
X-Gm-Gg: AZFdTZcDYPuhUIfCKKEzt7rRhIXGHQ16A2spMhwc/qExhyQ5PHi1X23tuEyV6BuIkkV
 QhM25lSn/L2Io1IOOWR+R43z46pP60Ykpki/QnBWY2CYqIFRrK8mko82TGNVhPggnWsdwXVRsXK
 uQcRZ3Cc0pZ3Pw/x5vVaUu/htQjw7poCnvdtMANbaRemMNk0ZHO/sDFS+MwhYM8Q4IwgaI9fO/G
 3nQ+XKsXlW/pdUYrtlmmwyEBWarLm1ftZTK6tBry91ZLsr/cNUGxBCFsbd0t898W0GU+vd1eEco
 jGII0jZ5L28hESbBrF2c9SMsKDYGqYVp7DZXtnoqUxPqw6Pt8iILlXZDil8+sKHtHThw/tC1hDk
 0k2lA8lF1+Tk8W4QZ1gzxslbYQ0Q5OH9Fz0sMph7566P/zIWrbxsrV7mfh2N9X3toEZmcweANrN
 +rBA5N2cJrv6rFy3O7Py7GVGyM3N0Wm4cuKJTQxqnQyHUZ6P/hlqd1HiymFGaDZoKS6nFnOg6Ra
 A3Ho6ywh22lh576/Hq/7pC0/oF6OW8HvMQekDNZSdb1hAvpMROaFEzg8OLcUW/nUzN893DX5lYO
 VrJB7avEKJuBmozTFIiKZzLTP8CnYFzoPau/sKbTJXysOm3sEOyB+0I+loSkM67TrnriaMUeuJl
 rKzEuZcxSa5RiTOCN9nuPiY2Er5JucJLbkkD6e4+2nVdbnB2PMqKbww==
X-Received: by 2002:a05:6000:186f:b0:4f1:492d:25dc with SMTP id
 ffacd0b85a97d-4f1492d2726mr33070527f8f.56.1798537651190; 
 Tue, 29 Dec 2026 01:47:31 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1392ffdd5sm43221391f8f.51.2026.12.29.01.47.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 01:47:30 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alastair@d-silva.org
Cc: trini@konsulko.com, andre.przywara@arm.com, daniel@makrotopia.org,
 peng.fan@nxp.com, neil.armstrong@linaro.org, dlan@gentoo.org,
 dlan@kernel.org, enzo.adriano.code@gmail.com, junhui.liu@pigmoral.tech,
 hdegoede@redhat.com, ilias.apalodimas@linaro.org, jh80.chung@samsung.com,
 lukma@nabladev.com, tanmay.kathpalia@altera.com,
 linux-sunxi@lists.linux.dev, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH 26/26] sunxi: Add Xunlong Orange Pi 4 Pro board support
Date: Tue, 29 Dec 2026 11:47:28 +0200
Message-ID: <20261229094728.1023531-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261113023236.569054-27-alastair@d-silva.org>
References: <20261113023236.569054-27-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:24:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

Heads up before anyone else runs this: DLDO1 gets set to 3.3 V, but on
the Orange Pi 4 Pro it's the 1.8 V eFuse supply.

- schematic v1.3.2, power page: DLDO1, 1.8 V, goes to VCC-EFUSE
- vendor DT: sid-supply is dldo1, with voltage = 1800
- my board reads 0x0d (1.8 V) in register 0x34, and boot0 doesn't
  write it
- your Linux board file (v4) already has it as vcc-efuse at 1.8 V

With your SPL run in an emulator, loaded with my board's PMIC values, it
writes 0x34 = 0x1c, which is 3.3 V. I haven't booted the series on the
board itself.

It's both CONFIG_AXP_DLDO1_VOLT=3300 and the dldo1 node ("vcc-sd") in
the U-Boot dts, and it's still there in upstream-v3-core-bringup
(32a54a0203d). Dropping the config line and making the node vcc-efuse at
1.8 V should fix it.

Two smaller things in the same files:

- the dts has DCDC2 and DCDC5 the wrong way round: DCDC2 is vdd-sys and
  DCDC5 is vdd-cpul, like in your Linux board file.
- DCDC3 and DCDC5 get raised to 1.05 V and 1.0 V. boot0 doesn't change
  either of them, so it may be better to leave them at the default.

Thanks,
Alexander
