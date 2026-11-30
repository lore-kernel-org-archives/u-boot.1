Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A521606A31A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 23:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nhF6Nt8E;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LPrxvKB9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E661380E87;
	Mon, 30 Nov 2026 23:23:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zjRfkGEpo920; Mon, 30 Nov 2026 23:23:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E15AD80E6D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796081025;
	b=Bpo25Bd8w5Qg+O3BwSMBvrmJONNY5ttAqq9bkJ519AZe+X06oBxSTsTtFNLGWovGpzp2
	 BFnkMGA1sd7cLGqFOm0P58RmqxEmCeBinq6gGp76qjF9oVPwYXquXB3HrryJNHpTce88w
	 WycOqQrhbOivgX0A5BUsSI4vqiulQqp2Q1HxhPyPWhiAi0ZVe3D+qf1XWEMRuGsUqN/mA
	 LAVDjNvxCapZltM0TIcNf27J98Wr8IdpN1Co0bZ+N1SqHdgxjqKP19wBPaDmA7DRzQiEA
	 Hq5CDeWcRiQvvSq7Nj8iUvrDqM9+BOx2FtGcpn7dkOl7aNDwf1qqhmhJnUEFCX7nqmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796081025;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FS2u8y94C9XnmDNxBKH2CGvrxhZs1gdKz9Z1HBoqTEY=;
	b=NTl02mlCkGEa4SHCsTV06DR6inYeVfxcYitlBwcFlahlyZCVQ+x25BCrQi9jcmZERWwX
	 UzopQSLwimYTrCWpXm9nja14iYoyiP55sDcg7KShvqHqJIZjclU2TPyeauovf/HGa/Qkb
	 xyN8/lBb3bKyfKiMe+S7fWFSPRMPhrRYXjZF5JangwWfNDBGg0bcF6pi+L4dJyL8on0Ma
	 fCu7Uy/G+Hkvsb8bJIbX0FXGm/z6CAIdxuBigPP2N/byqO0EADVz0qR7Ze+XM/WcpyYuH
	 /DXGuQtEQR1lynfq5aOxWyPNdxBspnOcWFlOgdFOrr8IHpJRG9En8CPKd+MtQF3atqg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796081025;
	bh=FS2u8y94C9XnmDNxBKH2CGvrxhZs1gdKz9Z1HBoqTEY=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=nhF6Nt8EXzloG/8vm1U6/hZs2KOSwu0i/C+LMgfO18qwdMGW1HSviriTBQSiUzhs3
	 WPQRRUSoLKG9Vo8dP0u9hqhtY2PGDqDR7DF48x/90WayfZNKOKffm6dQz/aqDJhU8I
	 zCJH3roEKVd87l3rpOq2hicycbVAZTVg8vJBLMFSNysFUYn6/kRVoHflfUjRSSoQkX
	 AMpqw1uE2bxX3jq0bfEv9Chjg4c85cVhXpaPFXU/L0VLiKLMmkcVHVrxzmJGUBbFw9
	 AcPw6ImLQoERXm8BIDh0LQLN0jsqKJBmgRDHUR2QWORI/t3ZEuUmk6ds1//2QJByrs
	 p+NCT+0tCC3kQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E15AD80E6D;
	Mon, 30 Nov 2026 23:23:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 78A16325
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 23:23:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6A4D040750
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 23:23:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wylk1oNtGqq0 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 23:23:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CB43A405B9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c32; helo=mail-oo1-xc32.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=LPrxvKB9
Received: from mail-oo1-xc32.google.com (mail-oo1-xc32.google.com
 [IPv6:2607:f8b0:4864:20::c32])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CB43A405B9
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 23:23:41 +0000 (UTC)
Received: by mail-oo1-xc32.google.com with SMTP id
 006d021491bc7-70059e4dab6so5944063eaf.3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796081020; x=1796685820;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FS2u8y94C9XnmDNxBKH2CGvrxhZs1gdKz9Z1HBoqTEY=;
 b=LPrxvKB9JRfY/f0jUGS9A8CexI1Mh5jrGv5XwTK3MzZKShYoJZaF0sxB9kjdisjJ2w
 HuS+mxj8E9/mxHOvT8oF2Whfml0jYdpxtGHYqU1AYBUHb4pdTNbxcOW2BxYrQgNplFX6
 rLFwra2h7M1lYiw7xYa7ugknAZFcV9PY+85PgTv/pYrIENd8UDOlOA6z9OknVHce8dLW
 VW+Tcqs0u9dKRQ7DmOb8wpVHtD/t+dKhYhmqkkBXAoyCzhVoJr6Eo1UwBCmat2RoTx6j
 YJUvv90BE48eimOuXJkV9s+tU8qtd2p2Znyl78vrVSS812igYdIojMHg907wlxo2Mjq2
 ou+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796081020; x=1796685820;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=FS2u8y94C9XnmDNxBKH2CGvrxhZs1gdKz9Z1HBoqTEY=;
 b=kMwDvgss4oIIL3aHUAZwf6lJHZ04rqDVXtm7jI0iRtNoWr7fRcqzUgKvV0kZ27YcqH
 hrzVNYkM2AJrIBb058khVlijPvO8dLAlpD821JhSQj3dj60qPbnjYo3j22zjUP/eIB9W
 VcX4YckJDw65nlXAQVINucxwgXB8/3RHWh6vhZKA+pzQUIyM6QIMOYSJRTLRobiL6Vqa
 /SVfFWwa/8X7tJksuCwePeM1Zvd+zopHXCZ6oq/JFSC4qUyRYC2Q1GJCD2xsru66ntWx
 Bv4kJOQ3hGsrQXdAu3tt+CEsE5vu1WagqhGUuxW9ADwMnSXn5BwS7AgBl3hYkx0eVE4m
 i+qA==
X-Gm-Message-State: APuU4Z/E4JE3xWbejNeKBNw/9U0bueHhBg8Azyyk4TmWziBHPvJbeQvR
 4K1MdhRBmc/7FV8wl6M+UYTnvSTfnM3/9CqaYiydHlTRRQSWpV+e7mGzOqih14egMX8=
X-Gm-Gg: AZFdTZcOGH1g4PLo1LOJp2WvpsgAVotAfJdDvv47VG9FffhzlbTI4JBX3KKlRwS1l0E
 solwLMWcgU4G0mBYBfDN+5LZEXty3Er7KXVtHvGyQARs4Y/GLrom0lefBeSJZybOIeRDeQxyrAX
 P1ILkyQgrvb2qTBdwUW5D/35dDgk4v5+nlkDUPQhw7SXGqUHWWeX6DjRQuScstVF9XNIMWYHrlO
 YeeZd6YxNteJy0YK6mGx8BN42vIg9QpV5PfYkMxuarBAgEZKyxqPgGykj0oxRm7F1g77evjUsIj
 zLFFVM35v3nmBl00rBRxeVQc6jxOcj+IYCLpbyLa0IPtS0H+vj22WWt614uVlm9fklIqw9kaCZ6
 ukDS2FQSwgJDJ0Fr45ednVUbQjjDHIOuS96gelUvYAqLTePv2rcGv5amYCXZfRCLnO5lEqoiUZ8
 JdoGN+LMjz+Fu2Sk/XY9adnjDcXBWFpnCVEnY3D4TmSNB/jrjFKpO8UvTes0+/M3F7OMiUTQSu6
 huxT+Yr7TVCPazwu52TE2+pBmsaK4aXsrl67xdUTi0eZ2GFaTQ+O36pAgwsBlK5FuAjWEqf+m4j
 Cw91dza7+ZPNruz2deg89r3I9+TaTL/+Xw==
X-Received: by 2002:a05:6820:3401:20b0:6fd:4277:16e7 with SMTP id
 006d021491bc7-71b394d84ccmr20235410eaf.23.1796081020211; 
 Mon, 30 Nov 2026 15:23:40 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:3038:df91:49f6:9bfe])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b380e5472sm25314910eaf.14.2026.11.30.15.23.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 15:23:39 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Mon, 30 Nov 2026 17:23:24 -0600
Subject: [PATCH] MAINTAINERS: Add David as a binman maintainer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-binman-maintainer-v1-1-dfc7df20971c@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWuiJV14FbHoZcpIDGkRiXh3x
 eIsvsX5L0gYCRO0xQURD0q0cIYsC3Cj4QEF+WxQldJS1pWwxLNhMRviLQ+jsLX2TgWpg28g/9a
 Igc6v2fW/024ndNsbgvt+AHRgRZd1AAAA
X-Change-ID: 20261130-binman-maintainer-b36dc2f16fd4
To: Tom Rini <trini@konsulko.com>, Alper Nebi Yasak <alpernebiyasak@gmail.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1327; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=UDHMu3AH79nq0ClAJEZYtkA5huC5g/Tw/LTXCkbVnOY=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrDgVt1XXssrkd4ISzhFWL9Puq6n7A9Nv1CH/9r
 JRTtCkLnVKJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaw4FbRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AGgkH/jkzRUpAKlZRudazoCXzMGRaZ+mVKV54zyTxmB9
 fSAlfopVmzUNt2nOXi2hX2bboD4ChhGuJulY3ZSeKtGGmGQmXYsM5VtPhTxN8vlqT8KnmF0MmgA
 RdzQDvC+n6qvZj9VziqA1jo1gUqiPgaz9FrPEpq6E8PHP+nlMNV375Gc4rvTpWtEekHDBoStXix
 n9sIr18j/uWZNhXX0yvAtF/2Acrd8tfpE/4NZQdsEBGHLRVOd8Hd5Qa7p0vSsPx4JrCd65YScrU
 2+djAKhwd2UB+5Tu2IFdVVpm749O0p8+NaqznGJiBWr0mcD1PBvyC0SQGrJuaFMH79g2ug5t4To
 04uk=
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add myself as a binman maintainer to help Alper with reviewing and
picking up binman patches.

Also add a T: entry for a new binman custodian tree.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
In [1], I volunteered to look after binman, so making it official.

I have proposed creating a custodians/u-boot-binman tree for this so we
can pick up patches there and run some preliminary CI checks before
making a pull request to Tom.

[1]: https://lore.kernel.org/u-boot/20261112-mtk-genio-binman-dtb-v1-0-65cfc9329c50@baylibre.com/t/#m36cda7ab10d5f8b54dec5066e72e24ccda53e935
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 33af5ed3075..18190fdfc0e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -819,7 +819,9 @@ F:	drivers/spi/spi-aspeed-smc.c
 
 BINMAN
 M:	Alper Nebi Yasak <alpernebiyasak@gmail.com>
+M:	David Lechner <dlechner@baylibre.com>
 S:	Maintained
+T:	git https://git.u-boot-project.org/u-boot/custodians/u-boot-binman.git
 F:	doc/develop/binman_tests.rst
 F:	tools/binman/
 

---
base-commit: 55e5c6c34c519947641c3a02e449f09a6c5e8fad
base-tree: https://git.u-boot-project.org/u-boot/u-boot.git main
change-id: 20261130-binman-maintainer-b36dc2f16fd4

Best regards,
--  
David Lechner <dlechner@baylibre.com>

