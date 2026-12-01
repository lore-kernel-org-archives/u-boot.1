Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42038606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 02:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JaoMNNwp;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FY/H+td0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8D26C80EA9;
	Tue,  1 Dec 2026 02:28:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iyHMd2g_Q4NI; Tue,  1 Dec 2026 02:28:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B46FA80E70
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092079;
	b=B+MEBUZfzdmnu7Ab+oAaxa645SA+CgW4u2SnvM5hKpOXbAEM7hKfMSPtlVliS6kQoGn5
	 zRoa9woQ3hoVid9QL5wU2G2slviwTDDaBSGg/etVtz//WESaYS8x6mQv4SEJC8vhsJODu
	 rOZnwdvJcnGd887eIn5O4eE61kPn2Qc3gQhLnG//IdqMojEFHOfGuru8Z2Ufi2d543Qh9
	 Q3cozU0W5JZxaXfgd7LYzfzpEwFxD5NtFage/YPKsiiQeX8s1ewxwZyYsj3cvfv40AK8F
	 miL9XOJ518np7GigmKVpa/uwqsoFbA/rFifAnxd4VqzNQQmt+IDjHvyNVxU4pN0/ewQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092079;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=4bVZTQUbgBzX98L0GwbFk8jzqKtUliHREs21VW/V7Ew=;
	b=PvFJP2XaUVTe+impgD/SeWwJo0TusrLyH6XPOjz5FFp268LF/avl4ruGwJ43pBH5RT/D
	 +QhvVmhNBjQUpt7Ths2NgTokmLWn4VhPYHNwbaH/fRXnh4xverya10u6MFWJY8whEE32R
	 XvigZAS9Vzn/pp1d4WQduQ5LUSxuzM8McKgGR32/xP2jOWypjHmNoiB1Ll0hEOD+ETkls
	 ImUDYv0sefsZ/hdec89H1+n8XtK2LysQDmKzzLR4nt+aMF+h0MqhwzKPNOCvX3hLwtkOD
	 LCD5suGcFJoaK2Qqgf/DekU9Pr2Y+CbAco2gdJzaIHF4mYusr0fagEfe9aJrhOGqkLQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796092079;
	bh=4bVZTQUbgBzX98L0GwbFk8jzqKtUliHREs21VW/V7Ew=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JaoMNNwpBBdBCS7tTmLSSP61fiUVcwiRIv3XNcs55ofszsbbbqD1gu6QDrfRMkuuV
	 rASRrnQCU+UiGznI3RldcuYxiIxyVP7sc0K+ZDpkYruJQhcFRu4D3TqmoNNjajYXjk
	 7buKjoNDZRB5Pdcns2y4+bv+y3mB3SaPtdg/xDjRbKdGvxlC+OcJBVLGfm22/m7HI+
	 DmTUv+RKlMLB4vldGnYHE/xHDrJwo3Jz8CIc01c6xwCTsFH139OjscmD7GPymTgRKu
	 y05omtSbWUGiSpPjYTqPixZMqN0mn6uUv7bEON76i4L+qEqlWmGqJPPo08XCQTPYbQ
	 EMFSIpSzafiUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B46FA80E70;
	Tue,  1 Dec 2026 02:27:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2958CD1
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 02:27:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0F36940079
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 02:27:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5ujw_5Nq5gCs for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 02:27:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3803340024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22c; helo=mail-oi1-x22c.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=FY/H+td0
Received: from mail-oi1-x22c.google.com (mail-oi1-x22c.google.com
 [IPv6:2607:f8b0:4864:20::22c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3803340024
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 02:27:55 +0000 (UTC)
Received: by mail-oi1-x22c.google.com with SMTP id
 5614622812f47-4c5d8c7f326so4424143b6e.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 18:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796092075; x=1796696875;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4bVZTQUbgBzX98L0GwbFk8jzqKtUliHREs21VW/V7Ew=;
 b=FY/H+td0xd3K89O6tFYVD937JCc0j0PCCeff5zMrIShYmcsy3r6ONscyWtwDZYf16f
 k6/eDaVHK4z5fNzKcvmv5fwQF5CewuUIRY7mkib11JX3Jouy7ty6vQnRMu0syhyoguSJ
 AqJ63q9lbd7PM55A16BhAfnO2+WOYNS9sLCRF/Xh2fCIx2DDGXqrcRfYo4oJWnJuUXuW
 1uh7gReZzy/oi6DqLwyE0r6ae/VarnAiDmT82/y70AEX81iTU4kIRMoSvp9pNKTKkzVs
 bYxIXTWEZNGoLDAgxQNWTfn0kgfO7I5ZXQosju7kk6FHindBo8dQHoE2Taa4+OvR08V7
 labg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092075; x=1796696875;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4bVZTQUbgBzX98L0GwbFk8jzqKtUliHREs21VW/V7Ew=;
 b=Kw5mAB+2+p4DZ841BIpckwVn6/ajieyuzw1uAaQFDH5yYtz5uBb4DPL+J0zYBlkMGV
 OF9+nH0l7UW5OVY23iknzScjnhXVJfmS15mfDf1bGjOug9CPM7PQGQ+wvgDX5JjESAHh
 BBs1Fl7Mvesl9/ZdnM/mtBp/KCQs/3x8UJzyp8TixudGdltIhfqgnKg7smvFbqv7YHkc
 g++ax/bMFR+nVvmje2yFn11UpWDK4q09Pp8IO4ZBynw7VtQ4kHKYtZA28NCtFD/Enqi2
 L4wR7WDz2cn2CJq5s6tv4jrKvdmcLhR7Yd6rju+8XKdv/2nPoYMy9W9bVvY3Rc1jfXul
 wh9g==
X-Forwarded-Encrypted: i=1;
 AL+hErE3frkDGlvppMcoZB0GitGhMR+qOSaxJ2zCsRen6BWy2nbzEiz18jc3LX8nbYGREMqY2nOWVlQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/eBiTcVc8Wq3THuqHD6MxrDB56e2vLmQNXXEu3GBWKtQVw5ioo
 YHcfzYI8Z7Vv1RhUsC7hk5WfHb+bQKeBURzkrhiVwrrFaIrsxYtZegZ6Kxh6RxfcIfihDdlwXEO
 YIKPY
X-Gm-Gg: AZFdTZfqrqVk5wnySoBRcDC32JWmhZG1/0GpVN0NTTbJtnX+qd8fTVpuWpUN9zVk7h5
 aBzpg/ZulYNVlgCQCYl0Uzj2qLdWjYqMntNqeL4ZSvZ2WBl1LY0FKcsu/D2LRTuGPg3mDxq5FY2
 OPPk8NgBzDUT2UwMLEvPXT2W8Cyoe+pRYxiv0NSwecLHYomQPfqqt6VAsJCJfvC6I0D4MP/Jk+b
 6LzOx4a2/OldXLXqv4HvtF4PYLmPc/XjhvpM5GnRJBJ5fbS0MtZygsqCNIrD54yr3zHqWiBHh6e
 1azHc18LKYk55jO6nQ0b+jkAXlsS3qG0bhc+rp3cmaipN/DBM2J++JNTKHgSLGoAlqw6wzBn+jy
 7hs0OmbGcjj1uAEgrqiomx+B+a8Q1EOOLr4gsW+XOurrazI0ScxQXYETrCKWsHFKlsV+XDwCEiQ
 ic0nnUnc5enI6pKhMHnsZHw+gWEC8+lf1QOyvw2/pv6J3ZjKd5z8oz/i4/OBR/KM4IVjhVC68JS
 i4QBHDGg+qe0yX4SJ0a2HP8ESI8skA9NGP2Z9Ju5jyvx787kZp90G9fLN5jnq0/kMlu0YMWOBis
 A7Ut0c6epF71gyWVz6OdpT9O600VIANe4ib+RJSZTpEUhksWdia0gu8=
X-Received: by 2002:a05:6808:f13:b0:567:f784:f939 with SMTP id
 5614622812f47-57a0bb54177mr31596663b6e.51.1796092074679; 
 Mon, 30 Nov 2026 18:27:54 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:3038:df91:49f6:9bfe])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57edd22ba0esm712132b6e.3.2026.11.30.18.27.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:27:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 1/1] binman: fit: skip empty data property for
 externally-provided images
From: David Lechner <dlechner@baylibre.com>
To: Paul HENRYS <paul.henrys_ext@softathome.com>
Cc: Quentin Schulz <quentin.schulz@cherry.de>, 
 u-boot@lists.u-boot-project.org, alpernebiyasak@gmail.com, 
 trini@konsulko.com, philippe.reynes@softathome.com
In-Reply-To: <41c792ab-1166-4554-9cad-c790d7a766f2@softathome.com>
References: <20261120154737.110128-1-paul.henrys_ext@softathome.com>
 <20261120154737.110128-2-paul.henrys_ext@softathome.com>
 <3881a767-5c42-451e-9518-fc769018a2b9@cherry.de>
 <41c792ab-1166-4554-9cad-c790d7a766f2@softathome.com>
Date: Mon, 30 Nov 2026 20:27:43 -0600
Message-Id: <179609206382.3054856.12311993619038910509.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3850; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=6ll3KGtDt0Qja+DMCe5KkGTqjWv+dbXKqE/W/+vdCRE=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrDjCgr8UhoqRFUX0sMvjJ/8wClP+O6vBkt70FS
 ukrP+qvhp2JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaw4woBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AHzEIAIgNXBgI4WQf/9nmWSmzh0t4nB88L5jkgOnhUgf
 JStNAkmC0oU0FSDw2zROt2+AseON5dgswtly0yePHLLUqSrE4C6jEj2Z9M1V4GWBhwFbXeU8qBB
 p0cL1Cn/pOR3LrhuKYHdrONYJ3Hf/LbXK6SbhGcDhyhc1npYJLmzxIWrleD2OFc50tQuSywmi7S
 10pueezxCXEFBRKNRhsE8J+9ULJPlll41jy0jjw8oBy3ixPm9Y7gRQVkzJy1pqqgYQRfabwkqnn
 Hs0YRlKB6E1K1gnW6NgA7nwPH7mcrO7t3QqUmXnhh4JcxbyZVXEfsoZc+Po+LYzr4ivbwEuOmJL
 76KQ=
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-23 18:21:14+01:00, Paul HENRYS wrote:
> Hi Quentin,
> 
> On 23/11/2026 10:41, Quentin Schulz wrote:
> 
> > Hi Paul,
> >
> > On 11/20/26 4:47 PM, Paul HENRYS wrote:
> >
> > question: why suddenly the check on 'data' property?
> >
> > This seems like a different kind of fix, where we don't overwrite a data
> > property already present in the FIT. I'm not even sure that's correct as
> > binman has support for replacing entries in an image, and I'm assuming
> > it should change the content of the data property as well.
> 
> I was looking at something else and noticed an empty 'data' property was 
> added to the final FIT image generated by binman when using the property 
> data with "/incbin/" in the dts file passed to binman:
> 
> /dts-v1/;
> / {
>      binman {
>          fit {
>              fit,external-offset = <0x1000>;
> 
>              images {
>                  my-image {
>                      data = /incbin/("myfile.bin");
>                  };
>              };
>          };
>      };
> };
> 
> When generating a FIT with such a config file passed to binman, trying 
> to decompile the intermediate DTB with dtc generate the following error:
> $ dtc -I dtb -O dts build/fit.itb
> <stdout>: ERROR (duplicate_property_names): /images/fdt:data: Duplicate 
> property name
> ERROR: Input tree has errors, aborting (use -f to force output)
> 
> This being said, it might be that /incbin/ together with the data 
> property should not be used to generate FIT images with binman. When 
> using blob entry, the FIT image does not have the empty data property 
> when storing the data externally. Nonetheless, I am also not sure blob 
> entry should be used directly as mentioned in tools/binman/etype/blob.py.

Given the way that the binman node is currently appended to the u-boot
devicetree, using /incbin/ would mean that a copy of the kernel or whatever
myfile.bin is would end up in the u-boot devicetree. So I agree that we should
not be doing that. A blob-ext (or blob) subnode with filename is the normal way.

So a fix could be to just not allow a data property in the first place.
Something like:

---
diff --git a/tools/binman/etype/fit.py b/tools/binman/etype/fit.py
--- a/tools/binman/etype/fit.py
+++ b/tools/binman/etype/fit.py
@@ -32,11 +32,12 @@ class Entry_fit(Entry_section):
 
     This calls mkimage to create a FIT (U-Boot Flat Image Tree) based on the
     input provided.
 
     Nodes for the FIT should be written out in the binman configuration just as
-    they would be in a file passed to mkimage.
+    they would be in a file passed to mkimage, except that image contents come
+    from subnodes (e.g. ``blob-ext``), not a 'data' property.
 
     For example, this creates an image containing a FIT with U-Boot SPL::
 
         binman {
             fit {
@@ -600,10 +601,13 @@ class Entry_fit(Entry_section):
             """
             rel_path = node.path[len(base_node.path):]
             in_images = rel_path.startswith('/images')
             has_images = depth == 2 and in_images
             if has_images:
+                if 'data' in node.props:
+                    self._raise_subnode(node, "'data' property not supported, "
+                                        "use a subnode such as blob-ext")
                 # This node is a FIT subimage node (e.g. "/images/kernel")
                 # containing content nodes. We collect the subimage nodes and
                 # section entries for them here to merge the content subnodes
                 # together and put the merged contents in the subimage node's
                 # 'data' property later.
---

With a test, of course.

-- 
David Lechner <dlechner@baylibre.com>
