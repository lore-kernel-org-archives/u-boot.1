Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3598606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 22:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=izDW5aI5;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=eldKst1p
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F6B060A69;
	Fri,  4 Dec 2026 22:19:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N2vD3wW--qIn; Fri,  4 Dec 2026 22:19:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C846A608B8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796422768;
	b=bYvkxKKUpZti2cp94S0Etdm/8dG2YCmN+JdCjMPKQFmekI2QyGKzZngIsK721kiS9Fq+
	 +aGv6EyYBk1i/x7BsxyVbP7G2mGQNirqTezUfxriibobxe0vpre59PLoRlSrR6KvWAFEx
	 lRt8WKeMMXLGBrm30uGz7HnyKB8ds8wJzVRPUq1EJGrFi9Pav1o7tlWWqvspmM4eMN6uN
	 XXhxkqtHj36SwnJb8FBx4kabgQ4Vf7kMYqT+o83BbLBahfm3CiYondzbJg6FDzumWwtCl
	 kWIFjk5wOgsho2+WaXC3HoTu1dqSo+n6mbLBxGxFMF/hyvJkZ2liL3ftI3MFfWSIceQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422768;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:In-Reply-To:References:Subject:Message-Id:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UtdpqZouX/7W7YavEpA0nZjdg+c8cYJKfGjORJfiGDM=;
	b=LaCo37iOq7YXv+L3KB8p92YdiMEC69sMGwtTByrlOPLD3m/6rPV29oDl0nQR4ni0/GTw
	 NJcGmIL8EtUbbpgwIJmvBt4b5mTrltzpUZzHMspu3rXFZ6l1h3GwcGUi+/7nf7ZwwEuAM
	 uvMxJoWpXjaQ1GsMQXxnxh+LVUKhxc3Afvrgw+gbpwhDo9tJ2j5XicAMnHf09T/SUW6Jg
	 QaCcfxNv4JFsyBxQrllxYDKhhtqc2KBXs8bPXTGbnWKVZ1LmPTTdyTmcc/og5JNFwTGGw
	 NUq7cA/zg0owO631WPhxCr2aE/b6E3RsY+O5w/GsgtSLNYCZrhJxXXoaPfN8bjZ0aSw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796422767;
	bh=UtdpqZouX/7W7YavEpA0nZjdg+c8cYJKfGjORJfiGDM=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=izDW5aI5OITMFwac4L8cSeQ1RZXLuYDKiAQv55nWBtJz26OpCf4T3hBK6nVKyfRn6
	 wtpBFJTv3/HPV/m5aw6rfD2oWzKMqdauBqmIQSRuVaaOgxcy1Ok+a0EP1allbPUqMU
	 Q1lIARgvSErIdcWcv3GrlGkEGgEYx9EJljHW+Q9aBGklYhlJL+QoWYM3iNzqHa+Gm9
	 eGuiOce4Jwa7gHPKdCdimJsKNHqVQiSLw3A7eL4qqqlTb3Ll59nF6uM1kUwaN6JK9E
	 5Nu3Ct8r1PABb2OwKNt784+F6dE32tmnjkt3Gi7sMOvD/upCFR+ps/fSKUlZxjG8wg
	 qy/KKhlBZ+Bpg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C846A608B8;
	Fri,  4 Dec 2026 22:19:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D270E0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0F6B983C64
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PQ8dphgf02z8 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 22:19:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 668EA83C61
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::235"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::235; helo=mail-oi1-x235.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=eldKst1p
Received: from mail-oi1-x235.google.com (mail-oi1-x235.google.com
 [IPv6:2607:f8b0:4864:20::235])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 668EA83C61
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:24 +0000 (UTC)
Received: by mail-oi1-x235.google.com with SMTP id
 5614622812f47-4ab8cb2a6e4so844127b6e.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 14:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796422763; x=1797027563;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UtdpqZouX/7W7YavEpA0nZjdg+c8cYJKfGjORJfiGDM=;
 b=eldKst1p7hzdr66waApjTCZJooFTcLOTVDftzSBv1HBtpg+peswTDJvVjv4ZEKY/iy
 nCGhsGk5BHf6W/5zdT58w3/5vydRpe0B5ZEU7IH7im/6xYojyZBnpxXopvM0xI/fj0I7
 cAS8cxnUBFik4wG85W2QG/YLd6+9ni5o1hmc8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796422763; x=1797027563;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=UtdpqZouX/7W7YavEpA0nZjdg+c8cYJKfGjORJfiGDM=;
 b=XSoknk0/yGlsd1xBBv6D/3Zna7H3CgIDft4IzKc/FKN7CQY77O1yX1YeHoMAlKbOhT
 n4Pa6uDK/aH1Rt2QtNh1CHzcY6F+K1D9+Prh3r5EksXyIWBy0zCdnNqc3lJVvhgrKcSd
 SItTIr/eTpfbXcB1gL0ak9jxHsez8pV92WsObpopq7g4i2cWRUgUwLNXOUp+maNjBtbK
 J0oLbC4nHOXF3Tlk8cLp2FmYYgvHHtuptxid0YUwJsMxWNQcUUz3YZ5zSL6xizRVoWY7
 WwoAazFUwZiuoywNw4idalUFH5wz9LkCebsQeLMmSDFHJLVlMoVDxtF499MpQpestlG2
 +wtw==
X-Gm-Message-State: APuU4Z8QqelgB9f3MsqBQEHA4T6/sJHpAXMZnp/AtHk0nX7KS+UysVoY
 stgINst+kYPvdQcBAflq3O4DcXYUwnK00EpOMZWU4sLdXtT31zLe0dRWi1BGSrQzk65am1qDzuB
 1Sa5OQd9lW7Tz
X-Gm-Gg: AZFdTZcDYX4Od058AYkynL1cap9MnzfqRLJIH8vo9eLRIIXSWVubvc1yIKUym8W27mA
 QEePw69m1RMI5B5rvJnqbEBM+mgbP3NXUt0qmXSUnoWgbveyHMsvWdNWrbjfIThmeLqYLzUjmL1
 PLrhCENMlva9j14DNSGxfhDEEJ84dx1OWcV21P7UH+2ECNIUoIlCdVfkBqYK+A4iF+iacx4/HZ7
 he/xo6Ng3e+8Oxed2H26dn0sqfSQZ0czBlG7JVu1DvLBHbz3ULMvHqEwBiLo+li37dskYiXVNeu
 ESzphgubA6Mda/Ucariup6ETbknmTzEBHEYFDmSvpb58q9qZjgrKxduqQEl9Ch4tbYsvHPtXNyg
 iEaWvvnGWhn9x8q7NGMe0qUyi34tu857AnpOk/LFUvg83Gkxq3Cwb5hUEufDhD02TkZrulRm3DQ
 LqXce7pSaoItbk4sYbq14t1qQz90iuFAjK1w1nJNpCmiwkc3H4hZ3ShjdRncSjMmuebpWdHPapI
 C6mN6ISKWGODxTNqad6AOEDTrkLjnEqy72wJTVpry8ZxgK+uId2g1swDbUXLB+HSwFe5Ri+xy5L
 RNK7akMQSQOgK0HI80g5hu7JxD+mFg9xWQrozknFD1wCHtwREImaOGuNI4nS+rbCDrIDxMhQqfg
 7vNaixuPVJ+SNemSx5ZMAp3UepvAHqSHFhEJgNEPDIQZndnmt1aeiE2ufdHvIjlfCs+qvH1h/b6
 IcoI7KOZdQ2FZbnDf+nrfLFQ2noOaVMw==
X-Received: by 2002:a05:6808:6608:b0:564:5fe0:dd80 with SMTP id
 5614622812f47-57f2081212cmr3204869b6e.49.1796422763090; 
 Fri, 04 Dec 2026 14:19:23 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c0c702dcsm2344048fac.13.2026.12.04.14.19.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 14:19:22 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
In-Reply-To: <20261116174307.3488283-1-marek.vasut+renesas@mailbox.org>
References: <20261116174307.3488283-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] soc: ti: k3-navss-ringacc: Constify driver ops
Message-Id: <179642276199.2436782.112331646614870033.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 16:19:21 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 16 Nov 2026 18:43:04 +0100, Marek Vasut wrote:

> Set the ops structure as static const. The structure is not accessible
> from outside of this driver and is not going to be modified at runtime.
> 
> 

Applied to u-boot/next, thanks!

[1/1] soc: ti: k3-navss-ringacc: Constify driver ops
      commit: 8b827bba2676b76879bdf1c70daf032bd8f0d7e5
-- 
Tom


