Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB37606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GmKfyM3u;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithiSj7s
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DBE8082091;
	Wed, 16 Dec 2026 08:35:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9u197C4Kt5Yv; Wed, 16 Dec 2026 08:35:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 391508209D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797410137;
	b=dunGPn/iCUFpec5+bYmfP2s6HDu5M6DcBUzHXTdUGv2luIihPP76MgalprBId8wDjsWW
	 bCL+/rAK+6GtQCHNnT7fc87qoTiQ5BZ5aGzxMLBQB9mbIdJf//MpRFh8euNZJgSRUN1ps
	 N1q40Ikd3Cpdj72uq5jIoyQ2Yy+R1/0U8wD1eiUeBk0/zp8+iW0Q2M+1zZmQEAgaU0JnK
	 I8Wk/U550WRpLfi7Y5502xmcTbWcUYrxHcUs2DTZoRfskm3DqGAFIip5nD2jd6RgKxR0F
	 k/kybf9tT8tXi5kus2bUd4Sd+wXPiLATV9rr6MpZ5zKnfENoLtlpVouqpRLbX2cnxOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410137;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zRwpDtSdF0pd9A9AN0aNqjsdQN94OrViP4y+WXyPGeE=;
	b=tS1GMGJJ/8z9bESdwVRxS854b0W4y37NC36XP7TkGsWWe8IJ4+As17akJEsTDOtSW3sK
	 iVPgEZFbDmcnX/tbqCWqM7AtGjD3ZMTJ1wfEe+kfrlO4pZWhjU8WlpNvd/zhEoYKinI/C
	 7jrY9Kyc+FdXNKrh5bp71YdGPfFrEtu7AyXfIM2PW9ZPxE/Lgl0XrsReISrrNJOowyqE2
	 KNYMh30mVIuaI/lgKEsZWqRlA+LvEBvUjbl2erwWU+FlYrRyNdXVO4F/ETnNXxI3NC754
	 p3ZPGEsGZkmkQPdQr5SwsCmoKQGPHT/HpHTixAKyJnELq08vZVjUeVLXRuWRSB5PMwg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithiSj7s;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797410137;
	bh=zRwpDtSdF0pd9A9AN0aNqjsdQN94OrViP4y+WXyPGeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GmKfyM3uh+Js6nYkURv4OzRMAKQRpWPa/byN074g0xLTBQA96maICu2JV7W70HjeA
	 GW6Fj/U310gNA5SOI/FFmTx/DTzOtjNxGWdcCM0alf+eUui6ILrDqnVxeNDQ+EBjqw
	 ay1CjWhRQhl5t4bbguABWOKakjL23KtJE6BxUEsXgP+TDfGXAV5LDmFRYydhbSCQqh
	 jHeKjvCISgZ3oKUd6StG259rAZveV1A581nFCm+zq06pWQcC2HXe25rf6J+AJ4wqLk
	 8bzxiaqztcVZUw6Xnv0PvAVzY9ieJwLF79VT6IV/QttXnHHjEjtYNGEtvpPLkYanHr
	 qDvbRdztHwQpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 391508209D;
	Wed, 16 Dec 2026 08:35:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 389F7105
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1BC1D820C2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1OWXSL5IfBbz for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:35:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 220F6820C0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ithiSj7s
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 220F6820C0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:32 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so13398485e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 00:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797410131; x=1798014931;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zRwpDtSdF0pd9A9AN0aNqjsdQN94OrViP4y+WXyPGeE=;
 b=ithiSj7s61ELq6agHc4aQiiKF830e1p362JZh3HiXJYMSlFRPHjbPKB2QndDArDuzJ
 A2HQN/MPb8ng1fFwJ1sL83FUq9I9JCLG0w855cJJRPfZpoPC7CAgbL6/3WS75WT72Dfj
 1Ip5IMgkF74so+FcecVby/vdLMe7DPqlEoB46L5kv7VmuBWPizB2RcEWECbgFRfT5lKR
 8YRul2HSXYOVYWhy9/rcx9J0jV2mBdIWu//bSjxOayi9Ew2wsPdAzt48I7rFJ9sIZ83i
 wT63arccxkqrRi9Oaxy/JUakaWRfyTgJOeH2WO9uJWQiUKD0+13prtwNmsA7NTl9cNOv
 jwhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410131; x=1798014931;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zRwpDtSdF0pd9A9AN0aNqjsdQN94OrViP4y+WXyPGeE=;
 b=lEOgFD/6w6EkLRSx4Ked0qtW94INUT89+3oq1rNzkjlsFwW7GPi5Xnt1g/6Q5qRMSK
 KMar41gSh6LaRThFORD87ERoxjgyAfLW59t5ZeKFvdlJVpbHWmIuswK291Pt57gYTDQM
 bJbxz2R6bP/oLXUEW6QHNTKwVOXDMchC1/vZjf5RktOvTqBJVGHA04wCEKqXgkUSukFc
 5X8AHYy8DhNOYCMHnjadygJpoQeEZ5ShPCKedT+0kmZORx2nYNnyZRH7ZEi5fg4H79WM
 oKYHP5Lf0rOxa7WueVrhAB/AkESTODwXUEkU7EU3XjBhxlgnNPMV2PAN/pNm98SfHcpV
 /AaQ==
X-Gm-Message-State: AB4q+uGYavCOhDhc5FuAYntjWVX2iH+Q2hMPH1wbqwqOz1r5qj0c6TUW
 qILuA+NpRM9oE5sWYA0B3AzkHuR+DvIf7ytpbKtxYk1zmyQ9yF5Lv6/shstUEaUOj9Q=
X-Gm-Gg: AZFdTZfeh6k6edbOKCic2uHtnZ3xttiSae1pgyaY7OCONI2LTHGp++qf5UyQ7YTtBA3
 2Ve4WMBuRkp+GQKgwdrnJSeNBhiF3tNb3laniwmy0TKq0/2mDDi0b6hz23czOc0iA9DJRB2fFmW
 ym++aT0XGamE7C2Ex8HsvXk67KFVVj/9XbupeV2+oIe8gRI2GkLTYhYIMKFWVVwKv9/ueHWj85T
 mF+QoOk2BFDSBZuvX5RQqTCKvKybPiXFV+XK7CQba33Lh2hneeu7nB8rjsTWjARmizsHhRT7nYI
 rlNf1OzEC3v9zmuaXoz68ywG1WZdl+FGRsqonSW7Pt97GoBKMY40M83l52oURC6D5Qf9JcnNFrw
 JbpAoOG8C9I/KLWDswBs7xvQluwt/pyT0UgZlMQmRxd8/IUbdIKO5J3ClE9Em825WuQRnrKH2I5
 ZPUJYRvuOtDzcwAzdmf8uh8jctjBfqsFrUHr9nPsoBeO+6QNdNJzZqVg/Iv+HhB5Ug6Dci3ZNBk
 Sam9girjuZhc8r4unLf6g97Z2YNYR+m1BSMG8Mb5sRYzIOKIOtwIlxeIPShrA08n7171+IJEmM5
 E5Cf4HLz8oOdkFBCOsfEglDSIJQmf08+c4pt5aP4Ytxu+beKF7oT1WEicQ0O0Q/8NkO4kfDrRfS
 b4uLxynkeFQWqadSagtIawdoH4PEVIf/P/xrUdiPNJP9v+lQhf8L0CfpsUw2Uu6vEm0aM8k+W
X-Received: by 2002:a05:600c:a00d:b0:4bb:be79:27 with SMTP id
 5b1f17b1804b1-4bd92e53fffmr30510105e9.29.1797410130714; 
 Wed, 16 Dec 2026 00:35:30 -0800 (PST)
Received: from localhost.localdomain ([156.202.134.12])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5ce08sm4058103f8f.21.2026.12.16.00.35.28
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:35:30 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>,
 =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
 =?UTF-8?q?Marek=20Moj=C3=ADk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Heiko Schocher <hs@nabladev.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>, Bradley Morgan <brads@mainlining.org>
Subject: [PATCH v4 08/13] xpl: Pass the make jobserver to the xPL link
Date: Wed, 16 Dec 2026 10:35:03 +0200
Message-ID: <20261216083508.51959-9-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216083508.51959-1-pepe.schlehofer@gmail.com>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With LTO, SPL, TPL and VPL are linked through the compiler driver, and
GCC's lto-wrapper runs code generation through make. The link recipe
is not marked recursive, so make does not pass its jobserver to that
command.

With Debian's GCC 12.2 and make 4.3 in a Debian bookworm container, the
SPL link of turris_1x_sdcard, which the next patch switches to LTO,
therefore fails at -j8:

  make[3]: *** write jobserver: Bad file descriptor.  Stop.
  lto-wrapper: fatal error: make returned 2 exit status

Prefix the recipe with '+', as the top-level U-Boot link rule does.

Tested with Debian's GCC 12.2, where the link now succeeds, and GCC
14.2, where '+' does not change the images of three mpc85xx LTO
builds.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Cc: Tom Rini <trini@konsulko.com>
Cc: Simon Glass <sjg@chromium.org>
Cc: Marek Behún <kabel@kernel.org>
---
(no changes since v3)

Changes in v3:
- name the container in which the link fails

Changes in v2:
- shorter commit message

With Debian's GCC 14.2.0-19, the link also succeeds without '+' at
-j8. The LTO images of turris_1x_sdcard, P1020RDB-PC_NAND and
T2080RDB_NAND are identical with and without it.

The GCC 12.2 failure was seen with the bookworm container emulated on
an arm64 host, for v2, v3 and v4. On a native amd64 GitHub Actions
runner, the same build linked without the '+'.
---
 scripts/Makefile.xpl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/Makefile.xpl b/scripts/Makefile.xpl
index 77746ec07cd..cfc1ad17822 100644
--- a/scripts/Makefile.xpl
+++ b/scripts/Makefile.xpl
@@ -544,7 +544,7 @@ endif
 $(obj)/$(SPL_BIN): $(u-boot-spl-platdata) $(u-boot-spl-init) \
 		$(u-boot-spl-main) $(u-boot-spl-keep-syms-lto) \
 		$(obj)/u-boot-spl.lds FORCE
-	$(call if_changed,u-boot-spl)
+	+$(call if_changed,u-boot-spl)
 
 $(sort $(u-boot-spl-init) $(u-boot-spl-main)): $(u-boot-spl-dirs) ;
 
-- 
2.54.0 (Apple Git-157)

